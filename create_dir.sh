
#!/bin/bash

# 시작일과 종료일
START_DATE="2026-12-31"
END_DATE="2027-06-11"

# 디렉토리 번호 시작
NUM=11

# 대한민국 공휴일 목록
declare -A HOLIDAYS

HOLIDAYS=(
    ["2027-01-01"]=1
    ["2027-02-06"]=1
    ["2027-02-07"]=1
    ["2027-02-08"]=1
    ["2027-02-09"]=1
    ["2027-03-01"]=1
    ["2027-05-01"]=1
    ["2027-05-03"]=1
    ["2027-05-05"]=1
    ["2027-05-13"]=1
)

# 시작 날짜
CURRENT_DATE="$START_DATE"

while [[ "$CURRENT_DATE" < "$END_DATE" || "$CURRENT_DATE" == "$END_DATE" ]]
do
    # 요일 확인 (1=월요일, 7=일요일)
    DAY_OF_WEEK=$(date -d "$CURRENT_DATE" +%u)

    # 주말이 아닌지 확인
    if [[ $DAY_OF_WEEK -le 5 ]]; then

        # 공휴일이 아닌지 확인
        if [[ -z "${HOLIDAYS[$CURRENT_DATE]}" ]]; then

            # 디렉토리 이름 생성
            DATE_FORMAT=$(date -d "$CURRENT_DATE" +%Y.%m.%d)
            DIR_NAME="${NUM}_${DATE_FORMAT}"

            # 디렉토리 생성
            mkdir -p "$DIR_NAME"

            echo "Created: $DIR_NAME"

            # 번호 증가
            ((NUM++))
        fi
    fi

    # 다음 날짜로 이동
    CURRENT_DATE=$(date -d "$CURRENT_DATE + 1 day" +%Y-%m-%d)

done

echo "--------------------------------"
echo "Directory creation completed!"
echo "Total directories: $((NUM - 11))"

