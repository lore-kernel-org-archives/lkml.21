Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509576;
	b=MpY1DKv3aWT3TpW0g6m2Q92fvfwBJOKVHdjtekQGWfLgNQOz6sK5ahBzvZ1bWtfO307c
	 fndxhCQR8IIGf0K8z4tyBXUlrJJLGWQ/2LZyXE3784XZntTDTL0vfc2/H7+Nj8AfkGTiS
	 VgqPyaKj202QFHNTHukQNpbwPvu6mzpspSU7KP8HSFUyuTxXZyJRaU2/WiEcdfRnRx3Uz
	 2HPXKkDkq+QlA+jf0+9u85qOI06S6McyWLbH7soOADzhQWeumyn3QRq6kj2aQ/VcnIfta
	 bBxlTjnRFRx7OXdAWsMYNrqF27+jSlOfozXCiVhXonNzJZZNO+M69CjjK5g1Stftw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HMvTZ383UAPg8nwnTM3+9B4/RCN+6ia3xKrASYhZlAA=;
	b=sjQnmmkmD+uAEhO0N0LJaD/Tuh/3VkoZ4RHl/CEWm5Mq8YfHz4dURJ9T05xtafh6gI+W
	 URF48oMLlAwfWEUcwaVqzuUKW/1HiyCeKkurLbd5MctHA8YzRq1I8ZjwlKmHZYHAs5h/V
	 7QqFq1tNyg5SxV+wmQZfwDX2aB5sPVDvi+BiwarQSIhY0YNI0DnucM6//9r7pQ3aFqX/i
	 KPOKYZEcXj+LOPuvi+y9+BibEZQUk99BHny5zS7mzxkYcP9e1N90V6x9eb8alY2g+LG/5
	 xdwF6+3I3oa8BKFcm7JG4SBNMZCanEn8Uwc/G+gTNCFPkMy4rzOAmg2LMwAjNClHYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3+WWGKC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZAT0nc5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683C4606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3+WWGKC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZAT0nc5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K67LN759751
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 22:26:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HMvTZ383UAPg8nwnTM3+9B
	4/RCN+6ia3xKrASYhZlAA=; b=i3+WWGKCzqAxSUbkG/2irI9QOmnpMfovpXs7zU
	UwnbDHEa0CEUlZHpu+cehLRhfRHQPwNXZEM+eGXqQx8KqWuJPJKlU/uF4TyLp5kA
	N627yeBIJT3CdMwEt0MLXnQD+4ygEW3GHqPguclxXfA0gtiqLuew3Ye6NVCPjviQ
	UuaLbHdU+eTSfPxZN7gmzB8OCYcLajEXKDmciKZs63/bgUDF0UxysyfMh11hpD2s
	IGvGfyGdY9zB1o8anKkvR94HXjgvK/AyQmcZSx8FOZDaGhkTH8WEP8IbEq/69tMi
	BhVRh62B8Gbnm8EjDpUVdoj2jOCVyA0nFskttTcXNjtrtihw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvt87c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:26:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a92c98adcso130994985a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796509573; x=1797114373; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HMvTZ383UAPg8nwnTM3+9B4/RCN+6ia3xKrASYhZlAA=;
        b=SZAT0nc5EHL4glW3MtkDN+G0SvvE0DvKldf5hRzur6PGsEqaG1nMM3kFiBgYPcA47S
         sYdz4ZZZVAGzhwbCFuuAdgmV94kpE0TNKF1XSFdS5qe2Hrag1vmAQ/pF76Kll5QMB+Ds
         408QFCqRhdkoeUJh8HoSi583QyBx/v6FEypJ1YL1ox5OUTdAvVLPPO8hg+QPCrogPwLy
         7M4z4IPDaPLAfJAHbPm9GWl4/dauKDVf4h6y62bkLjrtetbw+Gv1qLIKFiiQS9zKyopL
         f71T6d+qdfRvweGhXDU575Nw56sMVZVH+OdnSR12o12TJE2rgEAVSIY+tjVXh4fIQg53
         LmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509573; x=1797114373;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HMvTZ383UAPg8nwnTM3+9B4/RCN+6ia3xKrASYhZlAA=;
        b=TZtzEX+hgvx58SqEPFm/IiH9S5ATzYQ3umTRjkDE8yf0Ie6s2tGWKLn+HzR45Ju6pU
         ay9coHUI9ef/BbRBzhmQco1szvN0dyMKugmYYnxoeeuM3SO7anXwTw12v4Ro6xCNfirt
         eWFCQwsd+NOvpEEGiILsPZX5qeypb/LaZtajiXt0bkvFc20PYvoK615VFzhDEu3/DqyP
         1QgwVf7g1Jcb5/TNz5A8UMvt9VcpSXwgEktEYmXSsEk/NhIoUfJ4iKwKP4kHwGJmGSHS
         ZQzFMmfqCLDVNH/+uDdeqT9cQvhTX3Fj+71egakEkcFQLs2M7N2mI0RE2tbv1rC8L7Yz
         0d1Q==
X-Forwarded-Encrypted: i=1; AL+hErGSGluaDhKf9GMpZgGSnSjev64y152ggagXDZrnE8CiKGNJ8T7sCzw/2dALrdWv55BcEdFtG5mqjcBqQ6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NSMepWHsUZOhNCgrX1JXxJXAorjIDktrrynhO6ngWPobAhmoD
	VO1K6CoULMD6NOR4NyMIEL8Q324hPSTjMeKhaGKEkii5BrF9gim0yFF+gyVuDLlIUJYS7Tmxm3C
	4gnBJ6rJI9FW0IiW6jk/TNacIiP8cBlQABIUAwyIm55mOwWun0qLFfLl/IZHM4CavJ/8=
X-Gm-Gg: AZFdTZeFhi5bIRjxh1DCSo9IHGCyaX27RG4A//BoQoL/1FoMnjYjRxWHadAj6raW+LX
	EQvuBdXGlbUpjTGjrQftKLLMB45tc/v6Lib5mXhYDSBL46TIfS+E7BR0aa/iyyoKH9FE33k2+Gl
	iy+w+8YptAS6SqM42gz2kvPSkMF5jq+GK3mQjtJKyabYTmLFPAODZb6878DnlLO7n2YNxeKIuzP
	jh4Q0H4ak1GN5vhTnDa2/Q0Wkjb0FkWuhLrk/RfBFShMNrQBQDHMJ/S8bUSudaMppFGuwGNqUh4
	YlzDrclHgjgtzl9dojvTLKIA/f8Na9ZhuPHxhM+jo8VmNU4Iv3B4z2AFTS+2gbA5Exbi9PefP6z
	En9HcaUMyo+alrrXXy0meo0zhWRUFbK5MVUREd+3AjzJo6eIdIYRa1Nk=
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr1536447985a.41.1796509573386;
        Sat, 05 Dec 2026 14:26:13 -0800 (PST)
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr1536444985a.41.1796509572844;
        Sat, 05 Dec 2026 14:26:12 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm440147035e9.11.2026.12.05.14.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:26:12 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH 0/2] soc: qcom: mdt_loader: Fix integer overflows in
 segment bounds checks
Date: Sun, 06 Dec 2026 00:26:06 +0200
Message-Id: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgNpUUGvIg7FphpQK6moIN7d4
 viG/x9IrMIJuuIB5VOSxC3DlAWMs9smRvHZYMk2xlKNqz9wic6zYjxZwxIvDI6oDaNpqDKQy10
 5yP1f++F9P8kyz/ZlAAAA
X-Change-ID: 20261205-mdt-loader-overflow-fa009fc16041
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1224;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=cvm1K+irqHkx8zNXU0lX+ZKUyVnw8WUZR65SKKSiozQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFI+A9G6DWPoEYz6M/ZOaDeD6jD3/uSWyeJzcZ
 uzxS43Cu+KJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxSPgAAKCRAbX0TJAJUV
 VvlHEACaDZo21addEa73YqrwD4QerbToBVBHgYv+r0Kgogy9driXWdTZrTgRlDgIBWcq6qIT5gz
 /DF/keeq3Q144AwKdCIwpGKVCURrFWNzLoPB/WgrU978w//54xytuNLBSG2AtRGSgFX3D4Lb+9M
 udLvDOEtBZgI4kKQgrwz0l/5gZIrPc1SxMZVLDdKMRyL4ml5NvywnjoEYLH4GkdMfiaYhxFxdAX
 eY9YatTW4VOtOre4UO3jLgRtuFlYNG0TQrm+sWrM/bzdqgMM9Sd8x/+meQFhObYVGaP62UDkemV
 9m2HMcdQ62n2V7gwotZSqUiqu+ZCvGksFwJHPX9ayVE7DB0aQ7WCv974N6aEru5jNwIVV+WCNIV
 r21PGSSO6QZ4LHyUdbu4/3Amvk5vkeJdU2IJ4ovFr+FWKWkHECMB6I8fk0g8WsmUxrKti13aIOO
 KJj25XsaaYbtakVYD45rwtAT3ep310ZZzVN6n9kAPAJ90nZ9HzsALQvodrMFAdoC+lJ9tRJ4xHJ
 wCOUe/2ClfFC/j2uGGXeWcIqFsOSO2ZhhKbgS+69RNNZr7DlOiWNqFuWDJyrIp30Sv3kSVhwTn5
 H0Irwj2J76PssaninL0jTIF4awzGEvAktyJHodBN4hDjlzlH7Q2nMg0A2laEk8Pkf8gAj6XYubL
 p9Za1Ovp1/bvXYQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: fzQvAhcw5GXRDO8rDRsCYFIkXIII058e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX2A0X0Lr0ccOw
 o5KoZ5t2b06nAuAm1Wr/6ThA+H7RSbzcVZHb0cEMIlr+w/i0Rvwns1KEs6NSAaV8wuOHG9+eNzq
 zS6/m6V7U8kjmMOz4cXf0q+h8LuOeL5ZzAGojmT+AZ8J/eOkTD6uEKI2qvBtHxFg2Rt4x9a4JU9
 owiZjM3E7763Gdgu7N89DexXe/dRQPgCPAYUacvv6YIeuLQtxA0ZhfDfBYUO6MTYLXJIfBUhte0
 XgOaEdPSwcH5pYnvEQMlAV70z3kh6Iks+xsaVGeoisVKPWsYa9N9hOpi33ZhmsWovGUDx0eUqhS
 lfeLYskL6Gm0mCNW7bR1n7Pljad+bDt/dAyoC+MVsVLqPtF6x02kw6YGQavqHm3ZqpC3pu/T3o+
 Bz0rnHJ/SVRPMUz1dscXeSd1qT1BNWVXb7HYP9Yiq1nBNVInTBa+gtmrLj58kHhIoaTTQSY/xqi
 hbGavXIOHZqcYiVoGPw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b148f86 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WSaMw5yB1QCrmxH6U14A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: fzQvAhcw5GXRDO8rDRsCYFIkXIII058e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX78SI+JZi6H5X
 ZAcpehROFIHR3LvQJjmVzFPahIeQExy8cHykeKTKJsfVnCI+uWql38hV97ZS2k2oQc1cFCBH/UH
 4e5M8pXijnUS7dyrq2ZPjE2JVcPCn6E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050089

Sashiko reported that the segment bounds check in
qcom_mdt_load_no_init() can be bypassed on 32-bit platforms, where
offset + p_memsz is computed in 32 bits and can wrap around, letting a
crafted firmware image zero memory beyond the end of the memory region.
Patch 1 fixes that by doing the check in 64 bits, which also covers the
offset getting truncated with LPAE.

While looking at it, qcom_mdt_read_metadata() turned out to have similar
issues: it copies the ELF header using a size taken from the image
without checking it against the size of the firmware, which reads out
of bounds on any platform, and its other size computations can wrap on
32-bit. Patch 2 fixes these.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (2):
      soc: qcom: mdt_loader: Fix segment bounds check overflow on 32-bit
      soc: qcom: mdt_loader: Validate metadata sizes against the firmware

 drivers/soc/qcom/mdt_loader.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-mdt-loader-overflow-fa009fc16041

Best regards,
-- 

Abel

