Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258587;
	b=UTqXGzd2d5A4O76AqaIuEzGZvGqVdOLpdRC04nkEbB/Egqdk6W6bxNHol3SCInncNA7A
	 yAZIFq8eacxY7SQoKNY66R0CiSAccQFHX77NQm+p/u1nLxW6RkSu/blyXucyoMBDJaCcj
	 HislaALBuzlzyO7QDrHZ4wh5ACknVKp6AJlitgN5Go6Q5y9YP/f7D8wnD3r8jiEZkdbtp
	 +/GJy8YCeN9ymumY4YsvzRMo4o3wjuGrD/+lFL5X4uJaILidFGqFUIXbn96SRkTb3J2CC
	 gHyeAVWEvo37cct08PvMqRkSJocOYkLx+6dEhJ33FWKVO3QgHGxrUDbYHrjncSovjDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lFiPUIm+vG/cT1T5RVasjv3P9HVxdHFjiUGG+utNtEw=;
	b=UsXAGTgTlhZfXOBqZsm1GAEHYEM3dFI8zj+Nsn454NqMfJ0ZcaVu2fkvXGaCJC1YKBv6
	 uPJziRbik5WX5pc1p7KymoyR9aAUqSGpwys6bp2HFfYjPPcA89QpoANcGQSrvFXMBgrkI
	 Qxk1emF9wja8mu9doH9maxk//BJE8bAd7uFd7BQemaNTZvxhpmwJcospBQzslXHRriATi
	 DVU68Mp4Jv5/KHVl/NgYrhjsP/6eUoxRlY3uUi7RRh4l0zKY813qmDWy20UXtv6VefbUL
	 6fjKRtHKNnj/rWwx2CQQyD4FwXZnAPZFxhHVbtj8Z/Y7zi3+WIrFobf/TmwrsK736UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iPI15zj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G7yN9laf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33645606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33645606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iPI15zj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G7yN9laf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvwO962913
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lFiPUIm+vG/cT1T5RVasjv
	3P9HVxdHFjiUGG+utNtEw=; b=iPI15zj1Ye6zL2hRKM8J27BYh9/aEy5Gs+5Y1R
	CYTwn/F8jBL1TXihLrtW+yULjkMvl/zITCDgC4mzw7e3ty1RUcQqqI/Wgmov42S5
	sTIWrDc3dGoAFcGXaCaCppkbvLa3yCvkDP/9xkXTveo7SXwIrZWPQOB4c6Ffu+p1
	4STnTGuu0iu6wULa3jYSIASz2uj4MeZzyWR9zl9bMQQMO7YNBagbu7F3Ga0hsccH
	TpNAKSiBMlNbMh+0W5w4uUUw6byANe8Di381pf6iG0ilCVdP3uiOJIROV0fhuHmC
	rNLAQGTsbMZlgGXs4hGHEYFeOnJZ8XPfzx42WGYKTwVQieCA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjm05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:46 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a12a8e371bso946106241.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258585; x=1797863385; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lFiPUIm+vG/cT1T5RVasjv3P9HVxdHFjiUGG+utNtEw=;
        b=G7yN9lafBVL0RY2iU2RRzpM3IpakzcpACfNzUZMbgUADf/KWimtfuGpFSKBCOB1ZRI
         CFNqbxrZo51S/8NBQv6n4MQDUiwR5IEIksp/HYVm/xtbk5Oaq/dwmEIdSuvpguf9p7Kh
         byzALNn5OH5SfRG0JhiQOTQvFy7a31JMR87I6IRq5F2RT1Cp672go9z3b1wletPeLBp4
         XXHRlI+jrCuSAwWMXPhYxZD1J/ywT/cvVGUrgoCUu59B8tRuRtUkOtjicD0Z+dOa+IhB
         HwodCHUwdDJYBFopTHa7Zlyh7kKGkjTNEoNPgxOWlS/7RoDLkao444xpr9VmydwoXt6Y
         7k6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258585; x=1797863385;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lFiPUIm+vG/cT1T5RVasjv3P9HVxdHFjiUGG+utNtEw=;
        b=YdidqmudRNatlOI6+1esUWZWys1nDPa6IBZsww5/kP7ojTe1uhZFowM+hsXuYEyEr7
         TX/3DhGaN6uOncbZ9nrF1dMUNfkdzwpnk0TsnfmQPxxamrJ4ppQJzEX+2OPPIfUI/SeO
         d2hbEehNoaSODeFoERGG9kfSbeZM9Ymvz16p0Zy8bcTlulnd3TTf0qba8nA1Oi7O8TNK
         cztEEFW+P5/Afw8bnLxUxOh26RTT85NFyzv39SgV/zH9FPSXsfiaAtCz4cYfYmgW+zrd
         BsRBUjA79F/UAqXTUpSagZVEqzbt0P7NAXI6P4GFwZpDlgHHY10SP7nxP2oAi2RVOSfi
         J3Fw==
X-Forwarded-Encrypted: i=1; AL+hErER9INqo/7IpO8N49LvkGuqvjZ8EaUFDUrIH7nteVrv3il2od2sqyZlbM5jOVCm9ziFR3CWkukHPqFOuSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqSYiyIF+jgRA07c7IDJmQRp2s1nqEelF8p1bGcP49VYBTh4iv
	laZ9FaLEJuJ7T1yk+OmA7yliefJA3wN8hMb0nGw+lqqje20s15YEQHppUP9txW+Gn/V/+8XCwOH
	t2Arie3Gd4NFciR0uSE/Oj+VlUUEajRtFQBL5ofHuoGwwiAHmIzU+YhW6AygfIBeCRTE=
X-Gm-Gg: AZFdTZeykdSo2atZMLLgvRpanuDhCWwI5bKNk8tu9rJCkHswJv+9Sqye3Y2nEwP5GXb
	zhqNa/mJL3n5YvF9M1wC3g4EZMwdSabPOPZPjkAPpirjh61IOaSdmNh+d1lvkWvZMG/ub6yLAG+
	5PHKjSXqCf3swstoJ53C5Ehi91MyN/Nm9ojefXosVmQW0dcstEAacezs4N7rAstq3cPsOBVx4CJ
	u9DBOoCr2SL+igOUQ6aXbOGdN6QWQFN5neb9WGdHCY/DmXrecG+4k+CkKTroKLFY8UJutqlUxh6
	ZJmi5QLWCkPc73uwUulcF9DgckRWEZTDlntp/YKM9EhTF55GQkMaF3Jvg0iH43+6cnQS/WqK+fe
	zAoDQTQseE5BM5LTe78QbwBzxhfcd/DbzQ3wWfbr2UuJfYDpflxHMy+apnnIVF4BDBrXhi4xaww
	BvihdbXEklDmsf
X-Received: by 2002:a05:6102:54ab:b0:7b3:8f0a:f76c with SMTP id ada2fe7eead31-7db88f367b1mr3448544137.13.1797258584876;
        Mon, 14 Dec 2026 06:29:44 -0800 (PST)
X-Received: by 2002:a05:6102:54ab:b0:7b3:8f0a:f76c with SMTP id ada2fe7eead31-7db88f367b1mr3448539137.13.1797258584367;
        Mon, 14 Dec 2026 06:29:44 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v3 0/7] arm64: dts: qcom: Add the Qualcomm Seca SoC and
 Seca Ride board
Date: Mon, 14 Dec 2026 15:29:34 +0100
Message-Id: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAE79H2sC/5WU3W7bMAyFXyXw9RxIFPUXDMPeY+gFRZGtgSVpr
 SRoUfTdpzhdh6G7mG8M0ADPpyMd8nVoMk/Sht3mdZjlMrXpeOiF+7IZ+IEO9zJOtdcDGAjWQhy
 bMI2Fmoz11EYCZqPqNBkYes/jLDo9L3o/7m71LE/nLnu6/RyWVj7u99NptznI82lcpMHaa/9eW
 qMFutt85eNF5q2NOSQMaML2fjptX6iet/v778fWtk9n+nmV2vbPt0/thmqw4pHEorAahJJ8URO
 dQlKAyjk6w/JOwOjNSkLKqjFhVuJkakAUFzhVRXWVHHuJ2YSscSHk7Dys9RAdW3QSuhWOgNVSJ
 IgcCQ0X8poycxZDHwSbVhK8FO/Qe7TJeaOgQN76/qSZs6eCLkkBMn4hgHUR8koCGypcs3NOQyi
 c6BqkUBQ7LpkkoR8btbh3AlrAlYTSZZ3niCwVFbPPHrlU5chqrQ1aVBi0vBO6v9VZihU8+uLLl
 QUZhFxGsSE5Kv2lS/RRJeNvD2H1S/8Jez9gcmujeBsiA7f5nA4nmfl4OAj3Ib3AaMZwjU0xzOD
 gf/U+5v2sbXx8eBkvdrRj9C7mfr0c0K5WatymRW6RQtJYSs8yEv1D6rpBHqZ2Os4vy4K6wLJC/
 vb6sYsWm+iqzd5qSBI/KQ53b29vvwDZjbWS8wQAAA==
X-Change-ID: 20261127-seca-base-dts-a2cc0ff3f802
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7287;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=lc36Gv2eWa5vDe6+By9oLSaaoDx+roXd86IKgfJWxOo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1VUyxBl/rgWil3pSTdN1d1OvO6pehgOmvfz
 HbjHmgY+3SJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VQAKCRAFnS7L/zaE
 w00sD/42nhFrtkUedwm1QZoljmxBu02KJADpjbBYE0FF5iWzFO4Kru6swoxYXUS8SPZLRtSSTlv
 HdGLGOOpcY8WizcAEgGwgbXIZKi2Jc/EI8gF4uBaASJ7aGEqAnvZI+d5z10wVQ0zChyx15BPl5B
 jemYhSaaeAWYLoDk5NX0hSRK+IAUQhKFy2sc5ZeISMwniEZWNoQqaubvD0/C/5mA/7D6kgpVYmh
 m7EzdSS5NVbTIG/7wVHGfq1HEw8MViSUMTzfh7Hmm/l5/S0BJTuo/ri6fH67ki2xUbYruGK08b+
 sl7ljvpIvk86I8Fgd/QyZdeH5nh9o0IXcPgQ4vfnrRGxzNUPKmaZjOk3LO5cOzIqkhzx6P3wYG1
 iWQRZAvajKzKkb2kpdgX0Qyv6WV9E16KnPJWigBSP+B1SuLtXDb+zPlwLjsNtn1vrsawTjuQnix
 UkCAXvHe7+KvFk3WjKdQBA1YmSDualRsvgGNEbK6A+lpqR/j5/BfaRs4Wfzv6BpQ0aTxN+C0Mk4
 TwiadHvraLEJjt9a2UQCrp0l0P/sOdJzg9sc11RfD/y6/RNHecDC1gdhGqucjYZTUrDoyYZzt4N
 P/JZxDPXS7PA2CFji7lw3kJPbHXtbD6daBJ35m9hVOPApNJTnNQ1KNMPag4aPDWbJ19BaRvgXKB
 K9GfkuUO/Z5ajOw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX68jym7mWy+So
 GKr2dxt9ui7iBajB0/J1TD1J/2cxObqkxngwhL/iArxucay3eNsFaNRZwftMBxl00sF34t6cGlE
 ucMNxP2qzheilloYNmMoHu5N6Shb8tA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX+h3Xo/pkEEAX
 jy5wfTzU63TgIklQ3P2gwJrB86jjT7EvciZOrx3eSMb36JHmta/dWkRJj/zURpzSaLKb6BVRgi2
 H6aYwatkQ7tO8SMTeAAef5SyK68uVFuMPPcak+7h6jvPGhpwHaF6FXvST/iTggWTzULDHG5trE+
 WrRJIdgd80ecTiGWSpkkvA2eWKWFyCyph1hPpultR3mwz+dbIwyxK+vIHTx+goguHVW1mgieLr3
 0vU8xM1Ma85n9zvxEbD0YzioLqyuyndE6NPG/BQi75OL81hs89fAYfOG6SoXSCAEyOf9jBq4bsJ
 /rLZHI2hmfdeWmOmcitQnni71JjQRa3KcYNp+UXMEgtCDX1jcZ0xtlITb32XUpT6O2nMlC2dF+u
 CQp75HleCJRpKGqgK5NQlc9k7bycN2SNgDOdUIx7vrmb31k/MDcJMTdedK4hNb+ykGDZzgAEueR
 q29vxjObGUtIAitgs0A==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1ffd5a cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=APnRsbXsyVRh17_g0HIA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: E3kSG1iqBCl0F_2IXFfSdUvUx4F7p_-h
X-Proofpoint-GUID: E3kSG1iqBCl0F_2IXFfSdUvUx4F7p_-h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC. It comes in two variants:
the firmware-managed, gearvm-based one and the embedded Seca with
clocks, interconnects and PHYs controlled from linux.

Add initial device tree support for the Qualcomm Seca automotive SoC
and the Seca Ride board in gearvm and embedded flavors:

 - dt-bindings: Seca in the Qualcomm SoC names and the Seca Ride board
   compatibles
 - Base SoC device tree (seca.dtsi)
 - Seca GearVM layer (seca-gearvm.dtsi), where a VM manages platform
   resources as SCMI server, and the Seca Ride board (seca-ride.dts)
 - Seca Embedded layer (seca-embedded.dtsi) where linux is in charge of
   platform resources, and the Seca Ride Embedded board
   (seca-ride-embedded.dts)

Firmware managed (GearVM) device compatibles use the SA8787P part
number while blocks described in seca.dtsi keep the "seca" prefix.

All dependencies for this series are tracked in the b4 commit.

This is v7.6 material, a lot of dependencies are still on the list but
are unlikely to change much. This series adds basic boot-to-shell
support and is deliberately kept small in scope, more features will be
sent on top of this one once its in linux-next.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v3:
- Split the GearVM layer (seca-gearvm.dtsi) out of the Seca Ride board
  patch into a separate patch
- Use the SA8787P part number for the firmware-managed nodes in
  seca-gearvm.dtsi (GENI QUP wrapper, I2C, SPI, UART, debug UART and
  UFS) instead of qcom,secaau-*, just like Nord does with SA8797P
- Use the qcom,sa8787p-ride and qcom,sa8787p-ride-embedded board
  compatibles, with the qcom,seca fallback
- Fix the case of "Seca" in the model strings
- Update the binding dependencies
- seca.dtsi:
  - Shrink the PDC register span to 0x10000 (Konrad)
  - Rename the CPU idle state label to core_off_c4, as in nord.dtsi
    (Konrad)
  - Make uart14 a regular GENI UART, only uart15 is the debug UART
    (Konrad)
  - Add the missing i2c15 and spi15 controllers (QUP2 SE1)
  - Use the correct virtual timer interrupt for timer frame 0
    (GIC_SPI 31 instead of 36)
  - Cover UFS_RESET in the TLMM gpio-ranges (182 instead of 181 pins)
  - Rename the uefi-log reserved region to uefi-log-region
- seca-gearvm.dtsi: Add i2c15 and spi15, use the regular UART
  compatible for uart14
- seca-embedded.dtsi:
  - Add the clocks, interconnects and pins for i2c15 and spi15
  - Sort the pins of the QUP SPI pinctrl states by pin index (Konrad)
  - Keep the QUP wrappers dma-coherent; SE DMA verified on QUP2
    (Konrad)
- seca-ride.dts: Fix the sleep clock frequency (32000 Hz)
- seca-ride-embedded.dts: Describe the PMIC LDOs as RPMh regulators
  instead of fixed regulators
- Link to v2: https://patch.msgid.link/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Changes in v2:
- Add support for the Embedded variant of Seca
- Add Seca to the SoC names in qcom-soc.yaml (new patch) (Krzysztof)
- seca.dtsi:
  - Use 0x02000153 for the domain_ss3 idle state; 0x0200c353 resets the
    board during boot (Tyler)
  - Fix the uart19 interrupt to GIC_SPI 587, the same as i2c19 and spi19
    (Konrad, Sashiko)
  - Add #address-cells and #size-cells to the I2C and SPI nodes
    (Konrad, Sashiko)
  - Let the bootloader fill in the memory size (Konrad, Sashiko)
  - Add the qcom,apss-wdt-seca compatible to the watchdog
    (Konrad, Sashiko)
- seca-ride.dts: Drop the unused scmi0 node and the status of pdp_scmi
  and qupv3_2, which are already enabled (Konrad, Sashiko)
- Link to v1: https://lore.kernel.org/all/cover.1795517711.git.yadu.mg@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      arm64: dts: qcom: add devicetree for the Seca Embedded variant
      arm64: dts: qcom: add devicetree for the Seca Ride Embedded board

Yadu M G (5):
      dt-bindings: arm: qcom-soc: add Seca to Qualcomm SoC names
      dt-bindings: arm: qcom: document Seca Ride boards
      arm64: dts: qcom: add base devicetree for the Seca SoC
      arm64: dts: qcom: add devicetree for the Seca GearVM variant
      arm64: dts: qcom: add devicetree for the Seca Ride board

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    6 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 arch/arm64/boot/dts/qcom/seca-embedded.dtsi        | 1873 +++++++++++
 arch/arm64/boot/dts/qcom/seca-gearvm.dtsi          | 2880 ++++++++++++++++
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts    |  163 +
 arch/arm64/boot/dts/qcom/seca-ride.dts             |   69 +
 arch/arm64/boot/dts/qcom/seca.dtsi                 | 3515 ++++++++++++++++++++
 8 files changed, 8510 insertions(+), 2 deletions(-)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261127-seca-base-dts-a2cc0ff3f802
prerequisite-message-id: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 7399b1c51f0c1f6112ba6bc70eaf5b5dcebbcc6f
prerequisite-patch-id: 8a1bc7e0ff73c06fffa80209a01437e9a3508bdf
prerequisite-message-id: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 41a26c70cabe26e0dd37b3b39286ebb4b7f96775
prerequisite-message-id: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: faaa55a8ba6420c000261b41fef4c1432fda8ccc
prerequisite-message-id: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: bdf03999b4d5385217308d15361a170c8acb04c7
prerequisite-message-id: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 13e83254e1811e9eace31602b8c0ccaef0088c8c
prerequisite-message-id: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: ea118dfd714c013bfc05ec8ac3ed6c3b81b71478
prerequisite-message-id: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0c65b3171a0b021e90c4e564867baeffe972de90
prerequisite-message-id: <07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0ab3e46ac2932ee763320730032034428027eed2
prerequisite-message-id: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: fba35dee2ae499084b22f7c016ef44994349fc58
prerequisite-patch-id: ff676b22a0a3298815597ca9f346652bdb8ecacd
prerequisite-message-id: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
prerequisite-patch-id: 4e6b75239147eb16140d5c7b895f526c8607026b
prerequisite-patch-id: 96620675e2848010168e5e0fbfecc7904bbb271f
prerequisite-message-id: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
prerequisite-patch-id: 6490287ea56a052fabc7789493734f78512af0fa
prerequisite-message-id: <20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com>
prerequisite-patch-id: c5579ff9f5747748cc217ddedec8fe0af7d86fac

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

