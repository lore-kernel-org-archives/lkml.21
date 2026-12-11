Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995042;
	b=ZIVZ6mZsq9lcUSrCyWlRXDvbGXp4/75nW14lh9R+QgX13xUJAEWGQiPgtuBX+RKNe9C3
	 fB9ZLKfRwO0FBdFsf2dEVSpZAMA6kd/rCHCmT/HzOctMg8fPdti5s+tTvx4p50AjvIInP
	 y+o/rTVr3ATVsTN8J1rcpIN908EuWgXLPel+u0uKPl+UelO0Ueegm2gIyO9D8twLbekJN
	 ayiPo2kSMqDiNtOhpxa/SEPlvGKWk3vMSr7zpC0qdeSMtYdPcOjHKuvmyoIobFREgUaaI
	 71cjcmNsF4jsjLye/j4VR8tzmeAy1G4/ttm6d98nUrV6DPmFqDJnZJkmL5gcUsJw6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
	b=p7OfhZeWXnWU9ILbJrXbS7CjW1oHga+0LeyJII8msSUmP1W5cXLyXqwgJmfMy2G1tYCg
	 TmQBlbjYIIfCp6CrIjTWFamWdeW/Jk1ETAmwt3CFDI+e16L0XoxfskUg7YEsy2F1zS+Kj
	 5hf2Pck4PryBq6k1PV3rlYZAab+HhiILDAWdKTqmSwViB6YFDX4KH2+V/ljRgVSknjPA5
	 O5Q18xwnZ5Vi9dR8TVf1yGJlYNTMrskcSXm1xxSxiuDi176BfE2AKdtHhDtkydzZdHosL
	 eL+R0EzFQGudau7hS/SfpJLMZZIbayGKYEQLioBEpNnh0FIqSrzbcdGuQPBaskQe+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMmCNuDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dz5xDPyv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1B3606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1B3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMmCNuDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dz5xDPyv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pA901473768
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=k5DYAN3t293ngJWbt1IpXS
	du1YQ/3FCaWMVTscDCzLY=; b=CMmCNuDub9AqSomW4i5EduXCSG7EUij9ETkr8I
	uMrINtT9KMiIno7o4mdciacYpRDIRgYyYKVhGFwslK+WbnKu5ZGGbxctmAoJuX5D
	XWkDZRCbjAbNoujKSP7rd0+kQodatE5/KPnm0R6RmwXJLhOCFjUcrqny+RKpB8c/
	ZKCW5T4M724p+XBhFdu3M1hJr0/5BUJS6jNKHPs6m1YRw0swL+D2brxrYkdm7O7u
	n1wZaY7gqH4OOSuSAy8JOhbg/7v3ON04H8fVRV+OGrWHlRhj2AN3/zTIq7V52mLA
	X/4coM1NwKv84MwFippQPxFA9N1weAw2a+z9S4LCHCIVRW+Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1cmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:17:19 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990ca9607c3so517111241.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995038; x=1797599838; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
        b=dz5xDPyvsZHP0f50n8gsXRZGg6FSP3h4PuTh6/T/lhqN6Fx7Z1IunL7gYF3QCOt/Nh
         mnQYjG/Vd/cfKHrefRxGeMcra23+9kN6WHIjWhY0PItA2WhCBli2ThZGU/F8uliXGIzE
         WyYP5GA0HhmAgWbIhS9ccRMpnY2N4L3933Hl6EIZ3e7t3Rad1r1kR1Nj2ocTeTp2dZZj
         Giwn01jOxSM/J7JqGUqJUmwajf/PeTZGCE8XwHcphPXrCFjmjarPds46os1DipBbjA+y
         6Ys2fKOP6QnWnhyysExBcGkdInNonibr85aGbc1zRGtgmsdQ6GdiH3lW2XO1TK7i3ahI
         zwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995038; x=1797599838;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
        b=YQM8hUSUkkGt9KO/tPOzB57c57p5LUDCgCC4msqxvqH4gOzH5/TB1vHUiwv2QoRCA8
         XD1HnvTF95sjvCVOWNExwMY38PE9QJ1iWwYa64RpFBW7H2/a2cb2nUG4nVdzycQzQ/Y6
         Tpn22JpGzknQVDv9ONSoU4PnzVMBckSY7W6TDnH+lWBejuYXgGQzTm0wpP2wUo5/LEUO
         4QFAzi9n8T+iJsI5zkv3emi6YNn8rbrZ3FDhcDlBnjyYzXgG+/WhLd562H+EmzGNoU18
         yVPP8lzkZpc0S2edfF/PjKcXZ225vInX19pNQ64ufgXINM4PhJZjsf8cy/uerC6vCfG7
         0DGw==
X-Forwarded-Encrypted: i=1; AL+hErGDH7ptIbPCl7HnrMKJWMwgLkK2oqAGILarrbg2q50AEBh3naizIvfI0CQdz//DUvkcLth3FJGonRDguD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnxW7OSUFYJc/cPxaSE53VN+gnVHMJb66UZ53Wvm1ppkhJOSl6
	eS6nVasGUUr7BLcXkiu8qwSzSPTktP1DVZJSZyTMJsDmUIxTLKNmaFeB7syqcqHt9N5vcDqnENo
	nVnMFnyy1tW6RB7mDNoNpaCeABip9KUPWAzTyQRxzR/W3fD8zp/AGGC5EOg9Vh1fcwsA=
X-Gm-Gg: AZFdTZezd9ktEYdpDDOUOgF+YUEjCqowrSHUFVaV0V/ehisyz9uLQsLf5GjEzdtJkxn
	SMIr0GTzCvHd98AjRPJp9csykiWPiF20YCFrJX+tk5OdelTAk9RzNvZI+ClDkNgRSXZYM/KQc2z
	2PxmDS3KXBW2PD3pB5u5o9o2i0prdj+gEWFfeDw13pgZfLGIJT81v/UuYA/XpgmCFRnVYPkxMcv
	xhpS+HEPo6ycMEIVzjzPXi/BBGvUypl8821jg7nZrTY55/o5qAxEQ/02bWqBQ5prScUqbndPJy/
	vF2r2msLCCozCl4t+pj04WciO0ldHjy9OBFqkekkHrWHVq2De/4Vi7qV/SUqeM+dReyAW2m4yX5
	VBJe9stiCewiTgCucw2W/jhkt7tcJ+AEdguLyN48QDKVMg9KROqhL234+6rwcpxLTeq0gRmnOU4
	YoHevyZ8W9XVio
X-Received: by 2002:a05:6102:6a85:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db731c229amr2135206137.16.1796995038037;
        Fri, 11 Dec 2026 05:17:18 -0800 (PST)
X-Received: by 2002:a05:6102:6a85:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db731c229amr2135163137.16.1796995037546;
        Fri, 11 Dec 2026 05:17:17 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm524992e87.13.2026.12.11.05.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:17:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:17:13 +0100
Subject: [PATCH] gpio: shared-proxy: make the module built-in if building
 the onboard USB hub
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
Message-Id: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANj3G2sC/x3NwQqDMAyA4VeRnBew1W2yVxk7VJvWMGhKwoZDf
 HfLjt/l/3cwUiaDR7eD0peNpTS4SwfLGkom5NgMvvc3553DXFnQ1qAUsapsP3wvUhJn/NiMUmY
 JGrEfhqubkp/uY4TWqkqJt//n+TqOE3lrTx53AAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1578;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=3nxlWCxLooUTmKwl27xsDnzatdOztsWrhQNrjKbT/fU=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG/fbfh3OZoSMHIK2XP2XxWgg5MqanN53Vk66T
 wZIWdDGNL+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxv32wAKCRAFnS7L/zaE
 wzhcD/0ZfQeIwj9rle1adqI6T/+lUc0gn/aZPMNsa7y9+h/cNDrEveDVBQSxMoDhi8o1e7EcTvC
 pOq3OmVwJTMVyBH3wJikq7H3JYEYxGpOxg71yjeypybf2C4B2pGM+phuuu5PUjujzJb4J4JgBLg
 LpMm/MQ/Swk/Zmbz1RXcmYf9+LABADglS8NHXc7nz4I1+WSCz1DQdGgu0R3u8fPa6W3SP2ma3fB
 npA6KOHXynpXWDPMgFZEkEkMgtChj9A5kPL1qG6Y6QCL658VRVPw/RiLirAZkGjzCGZB1ZrsjVF
 iLUQ9sHbjXOYd2zjN2x0rlEjBlhCKvKmjvE4fmqpNUHLIOsuW8nC6hEKAQSD7GWfaQXyYNG6V57
 MzR2VDo2YqsQFXJK+I//RXbUYR0D7y+TRJp8DgJUpaFsmNaVhFULDWMH29veveiGXzOFxHFbAAt
 ozs/6VsczdDi03r8xSV+yHeFuT4pUePk61jH9uItdtdAoni6QuozStCdfgpuhB//c+pOETPo9Pj
 tqn1rtUd9a1RTygZOUFs3BS3fq2S4+ehjSPfiG0o+cvkg5PNNEju/ITtdqYkNFZYY+Z0EoIedha
 iqf0rFT+UtodrSWey2zomglv8ldeGMOdo94srQYjbH2l8j8AavCU4GvuHjB8dgEikBUPJ4tGc2f
 HqBIKW1N+C0omLQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX5Qv6qDIHbKPV
 gAD5RueFY30+eF1LVZVBOD8btp69926ZQPjATUvhFSCsUc9OuzNaxsYC9NSVuX/8nVr2YCYBakW
 y16yEz3AaDzuEFqNWxwtti0G8CN2Nig=
X-Proofpoint-ORIG-GUID: bTxue-a6z6dGp7oNS-VlEGUZ87EBYRdF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXz0q0pitQTB1p
 WhxkZ+2r4OFQzqQTVERV0hQwebHVvRWouotNSNAqSHbTfZ40WvPKvihfcChE+Xq9A2Hr5BfybhF
 7B4LLpOzJCLV7XXMALdPfmtRWc3qLJ9wp6i/34Cvq9ywvs/P7cO4Akxp6TwjfH+k/h0dCOsOANM
 Y9pNmf6L978zwZIg3ho+m+fnIFxv6Ibo1wxUQGUJ7o8/TtoNwoOMRTJUn1pVRwH3TcwIzVOihho
 2koysZzkn+rjXzBMvvc4KaVfe3Kp7uj75LlFFCam24kbSwfa448kNK7deBL3ufpDyJy+DLyehyk
 fAeixn/PK8NUxeU2bvx8cjTqVZqNOIWexkNUS67DLqcIFXPLwrmmtTJQLcAoX3WuTcdVb+nxroZ
 Tsry/EW07ZaOgJsXWUv1UEHx5BA5bg3y97kjIV4y6VCTH5SDiFmZ/64O7EiGvxHgk08QdRJAg+c
 9Wqi5HqFmqHcUJ46k3g==
X-Proofpoint-GUID: bTxue-a6z6dGp7oNS-VlEGUZ87EBYRdF
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bf7df cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=cm27Pg_UAAAA:8 a=EUspDBNiAAAA:8 a=bSWYRtQkPsN6Q-GNILYA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

If the onboard hub platform device driver needs to request a shared GPIO
manaded by gpio-shared-proxy as its reset pin and the shared-proxy
driver is a loadable module, the hub driver will enter an endless
deferred probe loop.

Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Cc: stable@vger.kernel.org
Fixes: e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy driver")
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Closes: https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com/
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
FWIW this could work as the alternative to reverting "arm64: enable
HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
sailed...
---
 drivers/gpio/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c27681e7c750fd8dd60f0b72240feac1..b9fc4c1891268c2704159da30cbe27ca268b7260 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2224,6 +2224,7 @@ config GPIO_SIM
 
 config GPIO_SHARED_PROXY
 	tristate "Proxy driver for non-exclusive GPIOs"
+	default y if USB_ONBOARD_DEV
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

