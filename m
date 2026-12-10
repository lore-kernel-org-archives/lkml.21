Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917045;
	b=rR2G5TgQxDd+tti0jEjhPHHwtRcdSsQRt7WTjWxZD2NNuzhN+UK4aFmQstIRWWm8wnAF
	 VsMwYr9z49RC2mi4amp41fHX8TIhJu7O4YlCvIjFl9uYfAHgMc09YzEitlQgokCyLsOrH
	 h9A0Lz8gCrf+p919Nf4xCDmTD960mqoOvDrBaBBG46gYPgi7mRyf6SL4ErWO8yIXCWYEb
	 GSkBnBwdIUERrrxlkhcxCxgYiBL6IGAOAsTM4au7n7xBEtYexDduMq7NaVWXNR7a6puro
	 W1qdyaSNoRgvD1xbjJZrYQvX2b3vs+te//WNs6BhozXppsWIRhK7mjyBwuOZ48fkaxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q9jfO4k0GQi+fhdzMsFy6zo+gYT9alADSq7EDai1xUE=;
	b=5aD4SIvg+BSuT/Y4T3TXt36oFXTDpjjnCvRbiZckOdFE5MqtTjS1k6/iQr2FsS0Xo/cs
	 /q8dLHtNliEWf5wdtzq053Um7/ActW9vn/yOfu9kYjfFT++WHzPbbzVz2n60kbAVsaOut
	 JAGGhGJzqKLUxJjxUGyJJntb+ObIDnc676HfsVwzclsk41LOHMc2fZ0//COBbtsnSRBLE
	 XjuJHCI/0mJcXlKFUyw61se6f36FuGSWjnA5n7+huYo3VZ5FmdBdfIDp6w5j+XxUDip0e
	 lFmB9iWI/181OFxzZUDOGwLKABSN19Qweg7o98+H2DFzLj7SB1J+hpjXfRfhQc+rR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i97iZPTG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4fKazps;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB64606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i97iZPTG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4fKazps
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD1vNO097817
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q9jfO4k0GQi+fhdzMsFy6z
	o+gYT9alADSq7EDai1xUE=; b=i97iZPTGPytUn4E12snuYkJVpsHl8IAyBDxEmq
	JiYPXSlkL7uj9JcCB/Fwp+uVYTEMWVzOd0tK02vxuOUnouW7uGUZ6Kho2xMD96Gk
	O78iPDfLLpzou4klRY8tKFa9L+JjkCsVxoLlxxZbvEy0Ts2ierDxPjgfhb61zKbm
	hpBHv1U0FR9JHJnauHiPkwZyV9RvpSB/l3Ur7N2BzSh582cz2Nvia92Mr6e/xuF6
	YesBKhQw116zGwNjM96dF2PYG3AANVo884ugvSbPIk2UsggjakNR1L22AfkN101i
	Qlyv3wOHREnABPG3oOVRcG8XA5ilDiUH0Dou72KM5+WIYRpg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghxq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:23 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so788835241.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917043; x=1797521843; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q9jfO4k0GQi+fhdzMsFy6zo+gYT9alADSq7EDai1xUE=;
        b=C4fKazpszXUyeWpcgrdPDizfL/xSdgJzLh5wrigb0St9wOKEAN5DylZui1YjZ6lXNp
         XsXYxMsqGqkHKMg7w57QGATH6kPkOz2u0AiLM0plL3CgXhJU0mrVhDsJRJMDJm3k/+Tv
         dYlLI9RV6gl2eaz4/DorcRB34ST1svZnHhBPsoWEWiqe+gt7hCXgub6XQ97Exo7JTX74
         PNYcX5rzhB35ZZAG1FiS4FbSRgAn5EYdpa+oQSCDXOMkUjJ8U6oFK37V6qsk67wm6dwT
         MwAW1yDITpSj5lx8/o8KkDyvRBmYrcYrGBR/t+dP1DeKz9e7MrBSYx6pxRnUxTpfqWT5
         gYEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917043; x=1797521843;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q9jfO4k0GQi+fhdzMsFy6zo+gYT9alADSq7EDai1xUE=;
        b=jZ8SyRmEnS+wdxJU6HzJJ9nriQauZeYlJdL4B8tfCbGVxo0HEwObTZ/hpSU5hsL/KR
         49Ows94DDmaXXjPGgoRkKKr2grJGIVR50MpieNUDX1IseCS/clFMSuB03UaKwjBAVwOj
         lpSNDMREwoGrByvSZ1aBqx7grJNNPtEK0u9O044QbUueobg84H2WZS55tI/5qGL1C2hx
         ykrLV0pv4LdyrehQdiQLkfKd4Gt5PVmkK4Q8/D5Ygjs1IXL8kSwgNztHnAZohW1YPjT3
         FVVxOwoT9SFWw9Hu7gnKf4MD3ByYz2N94xVzoLoogzSL0aHttFO0m+iV/JmS8ftAr7XF
         j8dw==
X-Forwarded-Encrypted: i=1; AL+hErGIGOXlsaPt8ATU30H+m2UKh7AskEdEShbLkPo2fMadt3Ys9Dkzvaz+rK1j81g6Kv5s2o/EGlN3VNLl8H8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1YhycxTZHuI7kl7bCCwRWzJudZ+BuRMR0ipSrk14v9vyQzfiW
	/ZL4bXtI6K+gEKj5UmI3uYuFyfqjfQH0xiDocRFb5V1m+taFkEytoCm6tyarnX0vS8s+cMlAPkE
	gNGkegKRpk4aZk+2LZtrtrdL+Tf8BH1bk7Tjqa9eRbt77qlGRdxyaQ9kRfz+VygpS60I=
X-Gm-Gg: AZFdTZe1IID9avRYBvIUzAkFD8+iHwLc6reW0g+QdNvDzh74iqr86aAt64FGVzK0awe
	0g8zeHqU2bG55hsxrmqU25J9ju8+NzRKqZsHS1TxXgIO0ihFL5hYRI82r/5MwCW68xeUCkewgGq
	hUYGtKLWLMCi+a2X/oKIZDMR/O+x+eSEvTq5PD9E2YIdtRla/UKXo9GWeh7TBiUeE7OYxg+lZ8f
	BxZYQfxLUQYh87T+JAXl6zxJlkbe3fH6/xCNNhDQmerj3dCgRIkRkU0/yIOFTz+mR8JMjZ7Notr
	VSI+6eHK9+kzrwmJ7ZOABV9k26QJx5x/mObPc6sCtpnFQ7sGZ3lTBxNihql/EtV+KVLpTRLq78l
	PdBcxm1Ez+TRX0Gzy3erwy3bKfonNAPUGk529lW9/G40nO8sTIr1mYz0F
X-Received: by 2002:a05:6102:3f45:b0:7db:2663:263f with SMTP id ada2fe7eead31-7db5b9c29a4mr1760840137.21.1796917042236;
        Thu, 10 Dec 2026 07:37:22 -0800 (PST)
X-Received: by 2002:a05:6102:3f45:b0:7db:2663:263f with SMTP id ada2fe7eead31-7db5b9c29a4mr1760805137.21.1796917041484;
        Thu, 10 Dec 2026 07:37:21 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm13041289f8f.35.2026.12.10.07.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:37:20 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:37:03 +0200
Subject: [PATCH v2] soc: qcom: rpmh: Fix use-after-free on timed out
 blocking requests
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
Message-Id: <20261210-rpmh-timeout-uaf-v2-1-1a016274f688@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyw6CMBREf4V0bUlvMQRd+R+GRWlvpcZS7Csaw
 r9bYOlmkpPMnFlIQG8wkGu1EI/ZBOOmAvxUETmK6YHUqMKEM94Caxj1sx1pNBZdijQJTdVZdC1
 ykGxQpMxmj9p8duW9Pzik4Ykybp6tMZoQnf/unxm23qEHxv/1GShQDRovquk0DN3NhVC/k3hJZ
 21dgvTruv4A1LWR7ckAAAA=
X-Change-ID: 20261030-rpmh-timeout-uaf-d4a86e21c0bd
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=16708;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=8efNK0jCu9ZZo59Sc/Yg+m78M/PZ3mKlida/NSzN9fQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGscuC7KkXouFsHTVDZWVAA4zw4WzlN5TaWJbX
 XeFATxC8RiJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrHLgAKCRAbX0TJAJUV
 VoisD/9iiISqBzxa1oocNcgoBQQcBbXkRzWyMuTRpMMQpgylkJMM9rnqxc2TuEh6PR1fSnTYIm8
 pg+58U3fR1L0cYifdwRbyVKIw7sjuN+i/m3Y4tg0rTnn82P3v7c0Lq/GsQ9ZkIMfbM1DacvsDvl
 UlF50z6jxsUGHaK7dP1ghp+U1f1Fc2MWDWzUU9EnuiMc0Sb0z1k9Fn/cqbENcUkU/5YncTGFWy6
 rPLrXBdCOGXaKdswwLGsdXdkW5ooj+fhbkoIwu3Xn7Hlk/QM8yTarazTOK4y4xn5yW24dINW0k/
 IDpvfcSJzm/P6VOWMRmM3Jrfn83U/S92WgIdnASoK394lmWe15qSYL7+IP33DJs2qhK04R5PT03
 5z5WAR8glTGYLVFbHegR4TsVrddAvIHUTKl+94WZqxkAvMk7bm6x8RR04NwyX7C8F7LHc9GavGx
 2Y5uLGfIyYbXZvsYUnoEBdPFShGSZN6GZf5w7p/Z8TUGSBjqxdKKfMXvnAxUOb8/w9SGPON+IKD
 4xtIxCy/B/tZH1UbhMfS7ubpqv6UPuX4cl8mBjthpudLoUqfnlvCVxmPOogKlcdvP1/6+aCmYbh
 qP15saN9cYzBsEV6pw0HKswo0/eeWxmbkvCub4bbouzRBZ0KIgNIau9porlBm/x9Vj3pFMnEAbK
 hdHILR2HXDPxvPA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: mm11VEpX4g1EG3SeTMECvqzj8fK2HQZm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX+LlBuhDckaOh
 llUk/603E4FB+TYWOl/xt8Qtyk8t1rF4Dk0+6QSCZNG65yJOz4Z3H2lv4GY0/OXp0FWG1rXmG3t
 igEPr0LgbDH5L7M9z82xhyOCNAV8FaLztqvT/Q/Y9Po0JVzaTDqBcyBLGIQjt/AhaQ0vhi9cVh4
 WNPq1hl0TYoNoiu8+mu1Hkx2VaYDFeiNQHcrAO1TzWPLVvbyxDZHVT9T3ZJhw8wVcDdmzmSUqmT
 qTnjxZIMftqG6P4ml6nSbzvz2sTRIl72oCOyys1XmTo+FwiGGkMyofxix4lJzbhkkCMM8Biooqq
 b9ijt+M26xl1+lGM2r5NFwJWZZwS5UII8thKDrvLMf0mnsoWuHKWGZzplk/QjHPz8Tkz0V/IO4h
 K6ZDCy8liuwcy1iAO2KoqXEojJYj+ZEW1k87k9tASBXcJ6NEPxcVOEiFogEo8KLb24Rxnj09JX2
 kwK4FGoBk2IZnfupbHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXwE8Wgv5kBsLU
 FuDVEgisCGDSBuoAdcfwz6ykag+baTWiaBPBKddAKFAfaYW40pMyrHFXTCJWEty1Lj3aEjfqbJN
 B00GoHkUzONOsgv0LAettVudLTj85W8=
X-Proofpoint-GUID: mm11VEpX4g1EG3SeTMECvqzj8fK2HQZm
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac733 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8
 a=R-SK7dDFYkcXDaEtFjcA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

rpmh_write(), rpmh_read() and the ACTIVE_ONLY path of rpmh_write_batch()
hand a request to the RSC controller and wait for it to complete with
wait_for_completion_timeout(). If the wait times out, they return to the
caller, while the request is still owned by the TCS it was written to.
For rpmh_write() and rpmh_read(), both the request and the completion
live on the stack, while rpmh_write_batch() frees them on its way out.

If the hardware completes the request after the timeout, tcs_tx_done()
fetches the stale request from the TCS, passes it to the tracepoint and
to rpmh_tx_done(), which then signals a completion that no longer
exists. For reads, the response data is also written into the stale
request first. This corrupts the stack of whatever the timed out caller
went on to do, or freed memory. rpmh_write_batch() even documents this
with a "Better hope they never finish" comment.

Fix this by giving every request handed to the controller a reference
count and by embedding the completion into the request. All such
requests are now allocated dynamically. The controller owns one
reference, dropped by rpmh_tx_done() once the hardware is done or by
the sender if the request never made it to the controller. Blocking
callers take a second reference for themselves and drop it once they
are done waiting, regardless of the outcome. A timed out request thus
stays alive for as long as the controller can still access it and is
freed by rpmh_tx_done() if the hardware ever completes it.

The blocking requests are allocated with GFP_ATOMIC, like the ones of
rpmh_write_async() and rpmh_write_batch() already are, so rpmh_write()
and rpmh_read() can now fail with -ENOMEM.

As a side effect, rpmh_write_async() no longer leaks the request when
caching or sending it fails, and an ACTIVE_ONLY rpmh_write_batch() with
an oversized command set now fails with -EINVAL instead of sending an
empty message. As before, rpmh_read() does not warn on timeouts, since
reads are known to time out on some platforms.

Fixes: c1038456b02b ("drivers: qcom: rpmh: add RPMH helper functions")
Fixes: c8790cb6da58 ("drivers: qcom: rpmh: add support for batch RPMH request")
Fixes: edbafe65eef2 ("soc: qcom: rpmh: Add support to read back resource settings")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c022766a-a45e-484d-9293-4587d4a4438f
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
This overlaps with Maulik's "soc: qcom: rpmh-rsc: Skip read requests
on unsupported platforms" [1] in rpmh_read(), and with his "soc: qcom:
rpmh-rsc: Output debug information from RSC" [2] in the timeout paths
of rpmh_read() and rpmh_write(). They are independent: [2] improves
what gets printed when a request times out, this makes sure a late
completion cannot corrupt memory. The conflicts are trivial, and I can
rebase on top of either if preferred.

Prepared with help from an LLM-based assistant.

[1] https://lore.kernel.org/all/20260911-rsc_read-v2-2-98675c248278@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261130-rpmh-timeout-debug-v1-v6-3-72c91b569a26@oss.qualcomm.com/
---
Changes in v2:
- Rebase on next-20261209, no other change. Keep WARN_ON() on timeouts
  rather than switching to BUG_ON(), as discussed with Maulik.
- Link to v1: https://patch.msgid.link/20261102-rpmh-timeout-uaf-v1-1-f1fe9d38f1b8@oss.qualcomm.com
---
 drivers/soc/qcom/rpmh-internal.h |  10 +-
 drivers/soc/qcom/rpmh.c          | 288 ++++++++++++++++++++++++---------------
 2 files changed, 186 insertions(+), 112 deletions(-)

diff --git a/drivers/soc/qcom/rpmh-internal.h b/drivers/soc/qcom/rpmh-internal.h
index 39441a25af9b..9d49b304ba17 100644
--- a/drivers/soc/qcom/rpmh-internal.h
+++ b/drivers/soc/qcom/rpmh-internal.h
@@ -8,6 +8,8 @@
 #define __RPM_INTERNAL_H__
 
 #include <linux/bitmap.h>
+#include <linux/completion.h>
+#include <linux/refcount.h>
 #include <linux/wait.h>
 #include <soc/qcom/tcs.h>
 
@@ -59,14 +61,16 @@ struct tcs_group {
  * @cmd: the payload that will be part of the @msg
  * @completion: triggered when request is done
  * @dev: the device making the request
- * @needs_free: check to free dynamically allocated request object
+ * @refcnt: references to a request handed to rpmh_rsc_send_data(); one is
+ *          owned by the controller and dropped by rpmh_tx_done(), another
+ *          one is owned by a blocking caller waiting on @completion
  */
 struct rpmh_request {
 	struct tcs_request msg;
 	struct tcs_cmd cmd[MAX_RPMH_PAYLOAD];
-	struct completion *completion;
+	struct completion completion;
 	const struct device *dev;
-	bool needs_free;
+	refcount_t refcnt;
 };
 
 /**
diff --git a/drivers/soc/qcom/rpmh.c b/drivers/soc/qcom/rpmh.c
index 360242a315e3..9c307e9594bc 100644
--- a/drivers/soc/qcom/rpmh.c
+++ b/drivers/soc/qcom/rpmh.c
@@ -24,7 +24,7 @@
 
 #define RPMH_TIMEOUT_MS			msecs_to_jiffies(10000)
 
-#define DEFINE_RPMH_MSG_ONSTACK(device, s, q, name)	\
+#define DEFINE_RPMH_MSG_ONSTACK(device, s, name)	\
 	struct rpmh_request name = {			\
 		.msg = {				\
 			.state = s,			\
@@ -33,9 +33,7 @@
 			.wait_for_compl = true,		\
 		},					\
 		.cmd = { { 0 } },			\
-		.completion = q,			\
 		.dev = device,				\
-		.needs_free = false,				\
 	}
 
 #define ctrlr_to_drv(ctrlr) container_of(ctrlr, struct rsc_drv, client)
@@ -76,30 +74,28 @@ static struct rpmh_ctrlr *get_rpmh_ctrlr(const struct device *dev)
 	return &drv->client;
 }
 
+static void rpmh_put_req(struct rpmh_request *rpm_msg)
+{
+	if (refcount_dec_and_test(&rpm_msg->refcnt))
+		kfree(rpm_msg);
+}
+
 /**
  * rpmh_tx_done() - Signal the completion of a RPMH transfer.
  * @msg: The request that was previously sent.
  *
  * Called by the RSC driver when an active-only transfer is complete.
- * Signals any blocking waiter and frees the message if it was dynamically
- * allocated.
+ * Signals any blocking waiter and drops the reference owned by the
+ * controller.
  */
 void rpmh_tx_done(const struct tcs_request *msg)
 {
 	struct rpmh_request *rpm_msg = container_of(msg, struct rpmh_request,
 						    msg);
-	struct completion *compl = rpm_msg->completion;
-	bool free = rpm_msg->needs_free;
 
-	if (!compl)
-		goto exit;
-
-	/* Signal the blocking thread we are done */
-	complete(compl);
-
-exit:
-	if (free)
-		kfree(rpm_msg);
+	/* Signal the blocking thread we are done, if there is one */
+	complete(&rpm_msg->completion);
+	rpmh_put_req(rpm_msg);
 }
 
 static struct cache_req *__find_req(struct rpmh_ctrlr *ctrlr, u32 addr)
@@ -175,6 +171,9 @@ static struct cache_req *cache_rpm_request(struct rpmh_ctrlr *ctrlr,
  * SLEEP/WAKE_ONLY requests are not sent to the controller at
  * this time. Use rpmh_flush() to send them to the controller.
  *
+ * The controller's reference to @rpm_msg is consumed, either by
+ * rpmh_tx_done() or on error.
+ *
  * Return: 0 on success, negative error code on failure.
  */
 static int __rpmh_write(const struct device *dev, enum rpmh_state state,
@@ -191,13 +190,17 @@ static int __rpmh_write(const struct device *dev, enum rpmh_state state,
 	/* Cache the request in our store and link the payload */
 	for (i = 0; i < rpm_msg->msg.num_cmds; i++) {
 		req = cache_rpm_request(ctrlr, state, &rpm_msg->msg.cmds[i]);
-		if (IS_ERR(req))
+		if (IS_ERR(req)) {
+			rpmh_put_req(rpm_msg);
 			return PTR_ERR(req);
+		}
 	}
 
 send_data:
 	if (state == RPMH_ACTIVE_ONLY_STATE) {
 		ret = rpmh_rsc_send_data(ctrlr_to_drv(ctrlr), &rpm_msg->msg);
+		if (ret)
+			rpmh_put_req(rpm_msg);
 	} else {
 		/* Clean up our call by spoofing tx_done */
 		ret = 0;
@@ -223,6 +226,83 @@ static int __fill_rpmh_msg(struct rpmh_request *req, enum rpmh_state state,
 	return 0;
 }
 
+/*
+ * Allocate a request that can be handed to the controller. The request starts
+ * with a single reference, owned by the controller and dropped in
+ * rpmh_tx_done(). Blocking callers must take an additional reference for
+ * themselves, so that the request outlives a timed out wait in case the
+ * hardware completes it later.
+ */
+static struct rpmh_request *rpmh_alloc_req(const struct device *dev,
+					   enum rpmh_state state,
+					   const struct tcs_cmd *cmd, u32 n,
+					   bool is_read, bool wait_for_compl)
+{
+	struct rpmh_request *rpm_msg;
+	int ret;
+
+	rpm_msg = kzalloc_obj(*rpm_msg, GFP_ATOMIC);
+	if (!rpm_msg)
+		return ERR_PTR(-ENOMEM);
+
+	ret = __fill_rpmh_msg(rpm_msg, state, cmd, n, is_read);
+	if (ret) {
+		kfree(rpm_msg);
+		return ERR_PTR(ret);
+	}
+
+	rpm_msg->msg.wait_for_compl = wait_for_compl;
+	rpm_msg->dev = dev;
+	init_completion(&rpm_msg->completion);
+	refcount_set(&rpm_msg->refcnt, 1);
+
+	return rpm_msg;
+}
+
+/*
+ * Send a request and wait for it to complete. If @data is not NULL, the
+ * request is a read of the single command in @cmd and the response is
+ * returned in @data.
+ */
+static int __rpmh_write_wait(const struct device *dev, enum rpmh_state state,
+			     const struct tcs_cmd *cmd, u32 n, u32 *data)
+{
+	struct rpmh_request *rpm_msg;
+	int ret;
+
+	rpm_msg = rpmh_alloc_req(dev, state, cmd, n, !!data, true);
+	if (IS_ERR(rpm_msg))
+		return PTR_ERR(rpm_msg);
+
+	/* Our own reference, the controller owns the initial one */
+	refcount_inc(&rpm_msg->refcnt);
+
+	ret = __rpmh_write(dev, state, rpm_msg);
+	if (ret)
+		goto out;
+
+	if (!wait_for_completion_timeout(&rpm_msg->completion,
+					 RPMH_TIMEOUT_MS)) {
+		/*
+		 * The request is still owned by the controller and is freed
+		 * by rpmh_tx_done() if the hardware ever completes it. Reads
+		 * are known to time out on some platforms, so only warn about
+		 * writes.
+		 */
+		WARN_ON(!data);
+		ret = -ETIMEDOUT;
+		goto out;
+	}
+
+	if (data)
+		*data = rpm_msg->cmd[0].data;
+
+out:
+	rpmh_put_req(rpm_msg);
+
+	return ret;
+}
+
 /**
  * rpmh_read: Read a resource value
  *
@@ -238,22 +318,11 @@ static int __fill_rpmh_msg(struct rpmh_request *req, enum rpmh_state state,
  */
 int rpmh_read(const struct device *dev, struct tcs_cmd *cmd)
 {
-	DECLARE_COMPLETION_ONSTACK(compl);
-	DEFINE_RPMH_MSG_ONSTACK(dev, RPMH_ACTIVE_ONLY_STATE, &compl, rpm_msg);
-	int ret;
+	if (!cmd)
+		return -EINVAL;
 
-	ret = __fill_rpmh_msg(&rpm_msg, RPMH_ACTIVE_ONLY_STATE, cmd, 1, true);
-	if (ret)
-		return ret;
-
-	ret = __rpmh_write(dev, RPMH_ACTIVE_ONLY_STATE, &rpm_msg);
-	if (ret)
-		return ret;
-
-	ret = wait_for_completion_timeout(&compl, RPMH_TIMEOUT_MS);
-	cmd[0].data = rpm_msg.cmd[0].data;
-
-	return (ret > 0) ? 0 : -ETIMEDOUT;
+	return __rpmh_write_wait(dev, RPMH_ACTIVE_ONLY_STATE, cmd, 1,
+				 &cmd->data);
 }
 EXPORT_SYMBOL_GPL(rpmh_read);
 
@@ -274,18 +343,10 @@ int rpmh_write_async(const struct device *dev, enum rpmh_state state,
 		     const struct tcs_cmd *cmd, u32 n)
 {
 	struct rpmh_request *rpm_msg;
-	int ret;
 
-	rpm_msg = kzalloc_obj(*rpm_msg, GFP_ATOMIC);
-	if (!rpm_msg)
-		return -ENOMEM;
-	rpm_msg->needs_free = true;
-
-	ret = __fill_rpmh_msg(rpm_msg, state, cmd, n, false);
-	if (ret) {
-		kfree(rpm_msg);
-		return ret;
-	}
+	rpm_msg = rpmh_alloc_req(dev, state, cmd, n, false, false);
+	if (IS_ERR(rpm_msg))
+		return PTR_ERR(rpm_msg);
 
 	return __rpmh_write(dev, state, rpm_msg);
 }
@@ -306,21 +367,7 @@ EXPORT_SYMBOL_GPL(rpmh_write_async);
 int rpmh_write(const struct device *dev, enum rpmh_state state,
 	       const struct tcs_cmd *cmd, u32 n)
 {
-	DECLARE_COMPLETION_ONSTACK(compl);
-	DEFINE_RPMH_MSG_ONSTACK(dev, state, &compl, rpm_msg);
-	int ret;
-
-	ret = __fill_rpmh_msg(&rpm_msg, state, cmd, n, false);
-	if (ret)
-		return ret;
-
-	ret = __rpmh_write(dev, state, &rpm_msg);
-	if (ret)
-		return ret;
-
-	ret = wait_for_completion_timeout(&compl, RPMH_TIMEOUT_MS);
-	WARN_ON(!ret);
-	return (ret > 0) ? 0 : -ETIMEDOUT;
+	return __rpmh_write_wait(dev, state, cmd, n, NULL);
 }
 EXPORT_SYMBOL_GPL(rpmh_write);
 
@@ -355,6 +402,70 @@ static int flush_batch(struct rpmh_ctrlr *ctrlr)
 	return ret;
 }
 
+static int rpmh_write_batch_active(const struct device *dev,
+				   const struct tcs_cmd *cmd, u32 *n,
+				   int count)
+{
+	struct rsc_drv *drv = ctrlr_to_drv(get_rpmh_ctrlr(dev));
+	struct rpmh_request **rpm_msgs;
+	unsigned long time_left;
+	int ret = 0, nr_alloc, i, j;
+
+	rpm_msgs = kzalloc_objs(*rpm_msgs, count, GFP_ATOMIC);
+	if (!rpm_msgs)
+		return -ENOMEM;
+
+	for (nr_alloc = 0; nr_alloc < count; nr_alloc++) {
+		struct rpmh_request *rpm_msg;
+
+		rpm_msg = rpmh_alloc_req(dev, RPMH_ACTIVE_ONLY_STATE, cmd,
+					 n[nr_alloc], false, false);
+		if (IS_ERR(rpm_msg)) {
+			ret = PTR_ERR(rpm_msg);
+			break;
+		}
+
+		/* Our own reference, the controller owns the initial one */
+		refcount_inc(&rpm_msg->refcnt);
+		rpm_msgs[nr_alloc] = rpm_msg;
+		cmd += n[nr_alloc];
+	}
+
+	for (i = 0; !ret && i < count; i++) {
+		ret = rpmh_rsc_send_data(drv, &rpm_msgs[i]->msg);
+		if (ret) {
+			pr_err("Error(%d) sending RPMH message addr=%#x\n",
+			       ret, rpm_msgs[i]->msg.cmds[0].addr);
+			break;
+		}
+	}
+
+	/* The controller never got the requests that were not sent */
+	for (j = i; j < nr_alloc; j++)
+		rpmh_put_req(rpm_msgs[j]);
+
+	time_left = RPMH_TIMEOUT_MS;
+	while (i--) {
+		time_left = wait_for_completion_timeout(&rpm_msgs[i]->completion,
+							time_left);
+		if (WARN_ON(!time_left)) {
+			/*
+			 * The requests still in flight are owned by the
+			 * controller and are freed by rpmh_tx_done() if the
+			 * hardware ever completes them.
+			 */
+			ret = -ETIMEDOUT;
+			break;
+		}
+	}
+
+	while (nr_alloc--)
+		rpmh_put_req(rpm_msgs[nr_alloc]);
+	kfree(rpm_msgs);
+
+	return ret;
+}
+
 /**
  * rpmh_write_batch() - Write multiple sets of RPMH commands and wait for the
  * batch to finish.
@@ -378,13 +489,9 @@ int rpmh_write_batch(const struct device *dev, enum rpmh_state state,
 		     const struct tcs_cmd *cmd, u32 *n)
 {
 	struct batch_cache_req *req;
-	struct rpmh_request *rpm_msgs;
-	struct completion *compls;
 	struct rpmh_ctrlr *ctrlr = get_rpmh_ctrlr(dev);
-	unsigned long time_left;
 	int count = 0;
-	int ret, i;
-	void *ptr;
+	int i;
 
 	if (!cmd || !n)
 		return -EINVAL;
@@ -394,60 +501,23 @@ int rpmh_write_batch(const struct device *dev, enum rpmh_state state,
 	if (!count)
 		return -EINVAL;
 
-	ptr = kzalloc(sizeof(*req) +
-		      count * (sizeof(req->rpm_msgs[0]) + sizeof(*compls)),
-		      GFP_ATOMIC);
-	if (!ptr)
-		return -ENOMEM;
+	if (state == RPMH_ACTIVE_ONLY_STATE)
+		return rpmh_write_batch_active(dev, cmd, n, count);
 
-	req = ptr;
-	compls = ptr + sizeof(*req) + count * sizeof(*rpm_msgs);
+	req = kzalloc_flex(*req, rpm_msgs, count, GFP_ATOMIC);
+	if (!req)
+		return -ENOMEM;
 
 	req->count = count;
-	rpm_msgs = req->rpm_msgs;
 
 	for (i = 0; i < count; i++) {
-		__fill_rpmh_msg(rpm_msgs + i, state, cmd, n[i], false);
+		__fill_rpmh_msg(req->rpm_msgs + i, state, cmd, n[i], false);
 		cmd += n[i];
 	}
 
-	if (state != RPMH_ACTIVE_ONLY_STATE) {
-		cache_batch(ctrlr, req);
-		return 0;
-	}
+	cache_batch(ctrlr, req);
 
-	for (i = 0; i < count; i++) {
-		struct completion *compl = &compls[i];
-
-		init_completion(compl);
-		rpm_msgs[i].completion = compl;
-		ret = rpmh_rsc_send_data(ctrlr_to_drv(ctrlr), &rpm_msgs[i].msg);
-		if (ret) {
-			pr_err("Error(%d) sending RPMH message addr=%#x\n",
-			       ret, rpm_msgs[i].msg.cmds[0].addr);
-			break;
-		}
-	}
-
-	time_left = RPMH_TIMEOUT_MS;
-	while (i--) {
-		time_left = wait_for_completion_timeout(&compls[i], time_left);
-		if (!time_left) {
-			/*
-			 * Better hope they never finish because they'll signal
-			 * the completion that we're going to free once
-			 * we've returned from this function.
-			 */
-			WARN_ON(1);
-			ret = -ETIMEDOUT;
-			goto exit;
-		}
-	}
-
-exit:
-	kfree(ptr);
-
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(rpmh_write_batch);
 
@@ -461,7 +531,7 @@ static int is_req_valid(struct cache_req *req)
 static int send_single(struct rpmh_ctrlr *ctrlr, enum rpmh_state state,
 		       u32 addr, u32 data)
 {
-	DEFINE_RPMH_MSG_ONSTACK(NULL, state, NULL, rpm_msg);
+	DEFINE_RPMH_MSG_ONSTACK(NULL, state, rpm_msg);
 
 	/* Wake sets are always complete and sleep sets are not */
 	rpm_msg.msg.wait_for_compl = (state == RPMH_WAKE_ONLY_STATE);

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261030-rpmh-timeout-uaf-d4a86e21c0bd

Best regards,
-- 

Abel

