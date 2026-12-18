Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588685;
	b=3qPT632eyaPs5oiQJDqjd9KTRTVgEmAOQ3ztXPYuz4b8IJUhEqTnpKsRG0TcGyFhJpa4
	 gAIgm2SrIHNCnYWpKVEHpmR8xYMhHEGbLQYlehZrpLYjjcflL2mrniP/bW0lfyIK5U6VF
	 rc6UqLZNqdLYCIG49dZrGCSh9wHMJQYwuxV9BlDQumAPdxByoVSzeiXp87MT3sFxOBAK2
	 94c+yx+f6oKnN6lY0Ox7f+Sn6LjeNzCT7jUV9Rx6YIdtFhYPA97hhTuq8i66LJWm9LVza
	 f7AsHoDqi5cRBVaDnX6wItBDZo2BIQ7dnVf5jAqNtbt+3V8kbcolNUh1wl2lhyxtIPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
	b=C1ZQAcW/AY/6YU5JVcaOvs07ACHp1W6t7Gf4iRL2y/CTIQHyABLVZzqWnCrMaHgZPiX+
	 0ABUg1/VXIxM6+EdSLbmR8mjjiNT88DWeWePqsj0DUqwhK1nW8bX1pzmES/cNr0x/Gnlk
	 7Bhtl44jQ6FaQdRuuTqRfjIEHXwiTHJgI4w2vD4RHIYQwASks2/HvT3qKZMBjIkof7BWU
	 bl65wjuWVjo+IZV/cJe74gvpJ1w3EH09Xw1ZFPnFCq4bWkkH+koNCdmDf8fYnfiDlQ1Ds
	 8tgEtW4gfIBZGoB6ODSaBMtsvJcGOhQN0wAk8zRlMxLPN08FzzyuHFRF32f976vHyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QS8akVLD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h06astQS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F9C60A261D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F9C60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QS8akVLD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h06astQS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7t03189185
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1N2FC6tUAREK4xYcrBwS6l
	kdeJ22Z00cuc7TThNdA9Y=; b=QS8akVLDxTsMOzP4wQlRfEasrZ6lh+hwMYQwim
	JVK1zelFf5dEshGisV+pLLE2yVneICy2JjulHJ8wLc/clHA1AfD6L7ztsxST5Xx5
	Q5CehSPzJKbdSIve7vCNc/RaW9wl/qwDOOovZx3A5b5JVIXdiLL/25cfeBhPBvUd
	T39Le1NKuDd2CloNyFQUVGTux1m16X0TojfyGOOeci0lozLNPs2lkh+05NgALCQS
	nOq9M/j57B3b7LkJVpCdtCkH01k22eriKfK879xPPIjzgnBaiUADVstiNUcuQgZm
	3npk0SF4tptyNu9LA2ceX7ARMqAEIkFa2ico/X6rexgAP+4w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313ppb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso382128385a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588679; x=1798193479; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
        b=h06astQSytU3JIcywJoSoGuqZ6RFsMHKPWNq/PUkkJUp8vRJMOfA5nWZo+fO97xPlq
         Wk59SZRy4rCeaRpcmO5smeW+82ejv+bCSObBu8z1VaeNSNhONwKWv4c/WXdBWQH12t2O
         0KzcczLo4pegG8cZwNdr1GYFA/hufiTu40CN7CMVuQFyLwYjviHt5Ql4GEUvIYcP13D3
         LhptBlW4l/tRgLcbbf8mMeaVFEXZ0kNdRAumtXAZuETdIp9dYaGtjLY4godPDLzZAxbm
         1+90QrMxjOGoz6PVYsOwDp0THMJtbXPs6Y92l8I6QUTF9rScU0fPFVLLmBTvO4XUKbXi
         9YSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588679; x=1798193479;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
        b=KIS9YTmwuhq4Q2RtlQc0pJLT+fjSJ37h1JdrcZnssXelzc+GHQWjTG8Ne0zToBaE58
         c3pdpzo+UVK0BdtJ7kH4BU6uCzLpGXY8V7HRGv1u/ScH+rqoALFInTeAtbxXGG+dQwO4
         Ojj6mobt+jiSPTB6KIKm0fWjUUAVZ9BwvuuBaYpC5v+cPBHEyP0o+5DNJpP1/X6/pg9D
         oH9GXDGFUsak3+v+j5WcpgPZq9i9ydgzl9ltBnpGNEAF8c6MVCvLryn3CZLFcUE8K8tm
         ypr5VFfYXkwVzkDAzRAvsT7abUjMBOLg+P040FeDwEOAzoWZy1unu54RWV2BPJoUJfUW
         jpPQ==
X-Forwarded-Encrypted: i=1; AL+hErGc1PKUoySOmIrNzPj1RkD7t+ICtc6P2ewjLadNOIZvynDYlj2j2kBgw4dI3+VUgiWTw7xsAcca1awt56s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHONxGxaPO010/5Zsxc+7VVocsN3AzODszlKmiDpq8pWYDf3GO5
	/X6tq+W5PGq8fE9Q+Yraq6Gpt4d5YFePxR6QYlgqtaAzC+rcE8xz7MrOcSIiGfP7k6LWVsByrTF
	yKlcHN4YVaDI2GA8xJiZILVgRZNHkE7e5QlzRJ4KpwWpHWcKYsbJswFQ0sXb8dycfHy0dvwxh50
	A=
X-Gm-Gg: AZFdTZcXyaxW2YrhJ1H6q4pm27J8o0eXbas0QDZL8PwZ/bMOpnXXBi5uanWweflJX+C
	NsrUb185pjf7HfaoFPFaPE8QHs1rosPCErFSVWbnx9moF9GqsSqIE+TSTzYiAYhABhKG9N71nB9
	1mPRtTMVwdSe1uXxEOfdKYETR38qZwy8rwqh6wJU6LL+A7unPlkjG4deOsyxuBtwbWy4JcbGPQP
	zQUgGCUOu05kPO0CkS7SNTQa5CYSDr43ZqCxu/jhkmz+vvKbp0/vDC2oTd/CTkPHVYkSC2q1JPl
	1YfPAqDeOr9haoL8VW8WBNE7NkoTzsNC2Xo9aTIBwCuSDICuR7ZKXcSiJ6yhxhFIgdYNmllIckJ
	LKKuahcV7zuQeqyJHiA2NQ92XygzYIwI6d914PWthd6Cn+2NLJ44qlIx/ca5cRd90H/wCk3JG4h
	nThaFi0udLwgA7gQ8I3p7FfVfITwODI9NH5slMhdxwtZ4hhwfyO5SykuWSDHMRejdZiri183nmp
	Q==
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr922430385a.75.1797588678467;
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr922427285a.75.1797588677979;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm13191216f8f.16.2026.12.18.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:12 +0100
Subject: [PATCH v2] gpio: shared-proxy: make the module built-in if
 building the onboard USB hub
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
Message-Id: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL8GJWsC/5WNQQ6CMBBFr0K6dgjTohBX3sOwKLSFRu1gRwiEc
 HcrN3Dzk/cX722CbfSWxTXbRLSzZ08hgTxloht06C14k1jIQl5QIkI/egIedLQGxkjLCo+OgvM
 9TNwChZZ0NFAodcbayboqjUiuMVrnl6NzbxIPnj8U1yM74+/9tzAjICipFbqqLI1xN2LO35N+d
 vR65WlEs+/7F3aXkojhAAAA
X-Change-ID: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Chen-Yu Tsai <wenst@chromium.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>,
        Arnd Bergmann <arnd@arndb.de>, Will Deacon <will@kernel.org>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1938;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2uZOujc2csyAfKnrAmxQNDnLMqoNaKg4SGcjRD9kuuY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQbE1dFwM1Y6+mOm8UjiFo1FUHGS+6eubBrFt
 cdK8FqUl9WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUGxAAKCRAFnS7L/zaE
 w/6oEACA8TFbEajDTZHleHffSgGVB0+pHT2F6pJQ1wELKjGbe+IVmQp29I8umNGGx6ncme3QEsz
 WB0h03ZnpiiqXUl6/RU55E7vLFRvX9Q5zJdAS97/NGhJqFqGxjoBbbzarNtzaSbvbogCovBztZG
 idVM1AARwRytu5tk5YMZCEIwpmd5WiRmB6ZG1wrNkUuWZK8se9sHNYdcjAb9LNJEdW67QEsrmgG
 ToAhM3svJ+av7WqclXLs+rTz/qRwNwiPOmPA3bglbR7Th3xYC5ZnNkELOua4tTRpZ6S+5HyeY6M
 0P19/rareUehyRap0QkqHaT2WkLKAYSc/QMQET2TlDp3YUG+d8WXpz4Q857BZjeF3d8wTp9fBCH
 9I6TPsXdkmeUKfuVQa3ejMPR4gHhUgiqXuWcK0jPM4CZ6InJJEl95cXbtGCOaCyNrgiMBNCFVth
 gMDxaehrLaGq8CA6v00NlPld3ZFYy5+1j1a7x9M3lqaJEEJj6Um+XM6YTGsmFgLjpjgNF78tZR8
 /eeROkO98DqaGyotlWLMVlYxySh/D6mzemZrNLwwDKaE7IlyGpcHvAvyr4rhPmvBtH+i67T498X
 JNS2ogqLzVdpwg2DlyxIruDc/Hjh3UvEeRM5YnqTwV7+k5vD5vSWFVY4xvI5ocImKzOwE9Gwzq6
 QmrsPqPAd2rGTMQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXygP3A4iT7sb7
 tno7MdtNhqC9PLh+X96w3tCd3XrZ/Zn/bZn25UmT935Vnl2qUSvfk4YwC8sqlok0Q93cA7snBzg
 3lKwBAnjtAqFMDwd1AXiGK2o/307dZE=
X-Proofpoint-GUID: TksGRbousB4Qgsua2Sod4__xzMMoMyoa
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2506c7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8
 a=bSWYRtQkPsN6Q-GNILYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX/XEtcyGb2jJe
 nIOBSYjYBzKzomsl++ehrCJ/y97sMLT9SCo6jxhWPxhQDPrV4pLTSRFSep8pDiN7Lh8aMoklK6r
 SEka1hjuA8fGumxE4Bi5rf/kddaKsp3s+R44AfEa30ZBoDMG/87qhwfME/cT5QuJiSVKIl3dBZ5
 vQuLu1Ph1M3zZudp8NLcj25p/qFF3uVtjbRI9ubPbDJTCIxsLNxRACvjrkhcYrCEv0m44WRjcg9
 pkta/RNeds0c00Vttwa9YT7+1dgIxhDksHz+tgJId52ldiXtfHxPH4lv+xSPj2GYt6OXodHl85W
 6SB9vlkncdFHHh4ijzMYcwfgEAKicUM+GM5ajNyAvNub/FVIn23cv9MOEw0xPxcbHIaGhYHb4Ib
 NHbPVlFXltqPsGdV1wrirCUDaKS+fcObxRCnfRQSeEqKUxd7MWc1wY2IBAiNsElkTxsE3SXbDsY
 HLo00gOdygA4QTJpS0Q==
X-Proofpoint-ORIG-GUID: TksGRbousB4Qgsua2Sod4__xzMMoMyoa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

If the onboard hub platform device driver needs to request a shared GPIO
manaded by gpio-shared-proxy as its reset pin and the shared-proxy
driver is a loadable module, the hub driver will enter an endless
deferred probe loop.

Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Cc: stable@vger.kernel.org
Fixes: e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy driver")
Suggested-by: Arnd Bergmann <arnd@arndb.de>
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Closes: https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com/
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
FWIW this could work as the alternative to reverting "arm64: enable
HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
sailed...
---
Changes in v2:
- Don't leave 'm' as a valid option if USB_ONBOARD_HUB is built-in
- Link to v1: https://patch.msgid.link/20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com
---
 drivers/gpio/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c27681e7c750fd8dd60f0b72240feac1..2c046e873e6e51d63a948e5f202459cd50e4ab3f 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2223,7 +2223,8 @@ config GPIO_SIM
 	  driver.
 
 config GPIO_SHARED_PROXY
-	tristate "Proxy driver for non-exclusive GPIOs"
+	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
+	default y if USB_ONBOARD_DEV=y
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

