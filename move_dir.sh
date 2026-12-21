
#!/bin/bash

# 이동할 디렉토리 번호 입력
read -p "시작 번호를 입력하세요: " START_NUM
read -p "종료 번호를 입력하세요: " END_NUM

# 목적지 입력
read -p "이동할 목적지 폴더를 입력하세요: " DEST

# 입력값 검증
if ! [[ "$START_NUM" =~ ^[0-9]+$ && "$END_NUM" =~ ^[0-9]+$ ]]; then
    echo "오류: 숫자만 입력하세요."
    exit 1
fi

if (( START_NUM > END_NUM )); then
    echo "오류: 시작 번호가 종료 번호보다 큽니다."
    exit 1
fi

# 목적지 입력 확인
if [[ -z "$DEST" ]]; then
    echo "오류: 목적지 폴더를 입력하세요."
    exit 1
fi

# 목적지 폴더 생성
mkdir -p "$DEST" || {
    echo "오류: 목적지 폴더 생성 실패"
    exit 1
}

# 디렉토리 이동
for i in $(seq "$START_NUM" "$END_NUM"); do

    DIR=$(find . -maxdepth 1 -type d -name "${i}_*" -print -quit)

    if [[ -n "$DIR" ]]; then
        if mv -- "$DIR" "$DEST/"; then
            echo "Moved: $DIR -> $DEST/"
        else
            echo "이동 실패: $DIR"
        fi
    else
        echo "Not found: ${i}_*"
    fi

done

echo "--------------------------------"
echo "디렉토리 이동 작업 완료!"

