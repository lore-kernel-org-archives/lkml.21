Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060490;
	b=1vUdBHVU+b9aMyb+0hCvoMy2NRg9/vxzDbhClnRXcXlQkg/FOxksEE4jG7V7GUFEqrfV
	 SbMiNB61aOPNmau/LOkXeeIlAgNsbNKRrZuMbbUWuf74RckVWGtf6QCjF/oGNHv+hhXeT
	 /4o5CdD4ulzVnETlq+yzxOzbwiZxoGMbwjKpVimfDxWkf+VAlazB2dnTsphSVBvd9jzPg
	 YDTuve88VLy1CfFzZ0EmJuF296Pl8QwSE0SxGDcB3tB++L1FsGDAg4lx8HagIGOhc6D7+
	 ImddqsnzL/KQX5sFFhNqNCLclTPbC5rCb36sEuat4CZbIWfg6VZ767mo/V1WiMdeueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
	b=1k+edc+TEtUVq1PwcFJxeOQ++Fbc5o4dk5hkMfLQ7/aHx2HK27tuRRpBmU1M/uJm5GFT
	 Qp6klrqd1BmZDC4w/rL9lmoE2XqKfIOFeC0se+acJJ9+GcCZENb5HdwfnKDpDXoYrn8B6
	 sfrVwyhbaO89CRg6ZJ+Wv1wp22ZUuBacvyHsGJ/B70wR8GXl+u6sTsp+GjV2WJ7QZ/pNx
	 HitAgz9yywblLYNTbJ+I1XkfuCsh4N4cJpdKTQd88/GOVkqrEbmHtBvXtsEke4Q8zuDmR
	 P9uwOM77bIrPu8OVxfpYmP/MXfpvMX0VbNpRNZf0jCtljVLsQx2EmoR1iOmky8sYUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaLSuDLt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXYv6hJB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921BB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 921BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaLSuDLt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXYv6hJB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjutN1406634
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AWbJxD+GBO188SOfRR0xzH
	eRVaARQN81yXQYs6gWDgA=; b=FaLSuDLtwUmCBkSskpmpd4ZpAah0wKJcqLyZma
	IgUo3owZyx0WuvVIDcTFXhj2yxCenVRoMyqCUaPAAw4W8oVd+QBNVs2dYq86zz27
	ZIHV9xqOdG/jLNh3W+Aphc9jGp3P3ULOeu7gSUdYFCg4XSfsr7Bh+18FqYMklzw5
	fBbtH93Rap0HJEJQ9d6LDPNVsVCmR4R+S53g7TT9a3dHyUTonfj6Phc5vXBkejor
	Yfn7+Zmu+pxXs6og/WY69diRjFR2s5GKPAGHHNs2iehzjQC13N02Y5E9zGfV8G79
	MS+yEpc00d58r4vFciE7An4/7/54yVlo0g/3jOgLNVgkpjkA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjh2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13261760eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060488; x=1796665288; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
        b=cXYv6hJBpn5tUwxpUbvKMdoC7Fzb9Sp5w1N2MqCABQFPsHD6DoS3HKMftBlmVdZAW/
         QrNTGpsAQ6nt1A6Th8gv60y9CBRfsprNQbkReyO5EJtCSssOCGec8u4VvfgNCKAKbtTE
         V6zsn0LZy/auWLIvGuppPpzaStJ1O7k7d6VT/tnhVgjXhCHJ8Cga1mHIfDmDwsNxOwOV
         ymJuETtkGR/GQ1X8k6wAj1NvGjnmmLJAJt0mFjWu3L11D6JGQB/OhxHDQoifNu4QRFwL
         b0RO2PfChc2aGMzHP2dSKgt/IShxQ5i93IEsHEbhgdTK6RabQbOxF0vymAtPApl6iYQ2
         SXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060488; x=1796665288;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
        b=uO7WfsP0FjZ6pKgru0UK5DT8IRVDFK1DGHsyDG1bU2UBBgSYFwYjGXChwLh1dOxMhs
         zpxLMlSQj4xIq0KEpxWiZIPM898ayrR5/ueW+Uhpz9cgRRvU2ZUwQFKo/uWT5xdD0GTG
         1NNrbFRly+2AsQyN3+2xZH6SmfY2CE5n8d6irit28joZrHrHn6L+VvXG+sQShZQn0V3c
         691DbS9YAbe8aOiyDi7GrQHOeF8Lv5Dnt+0T5xtei8xNm4eZREYwKGD7LszKrOBRLfoS
         U1eoUsOh7PG1IHr8sy9FdBPXo4uYX6PuggrZEoMr6ZRaKbXYwDEPS3WeKm+SY6r4yJ1m
         HQyQ==
X-Forwarded-Encrypted: i=1; AL+hErHCAiJlbkjXY08ZqxiV6b+Mb+XTyyagFUZkXCwv1qp4Fa4yryGBNc+3GPZwWabq88NFN0JztQ2qNdzFZsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eUnQ81duAcM2z51K8l6Zn3x+UqzN92gNJ2ruj3DxqlCd9VLDi
	u317iSBhdRhkq/Cuamb7gwQryDhCFGrVoRdmQPJroAFyoYdKx2UwREisXiTdZKO/kgQ7ya77Vdi
	u5hMl/8oJOthvlkUb4r/LLSV1Qp9f/bAV1MKkjZssXw5ipf9vdQhgTnOG1ZgnWt6snCQ=
X-Gm-Gg: AZFdTZchPbvIbQioDU5NGrnDZ2H7lF3QFnFPVXyIbTRc6jRVrTaMcm2YLxNCTrf0rZD
	H+KYN/o1MrlFPkBy5xVhMHEr+dxWEbceqboMUnaic1z2okMCynkVmJ4AsM/4cUGb82NehfhBTdB
	n+rewJAUJ3uIo4ry/Z1Hd3n1o6xdDDVloEaFDY7fZZKfOAcjKGRdb8ClSnFFGhiWQ68OxGc3LSH
	OoRbArK8O4zqNVz37vuaU2GxthD4D8qmWhgccFGAYi4Mc/+6aY2srryukhKJKWUxGNnhSEOpjrO
	kI4QgPL0XLPBhNb9IFYlR3gys4RrJp8uCIdAV3UqYveBQY9yPkjt+PLIGVo6WefQPtXMNKAqN/w
	WG3jDwD0nflWHmJUiFib0fCbcEFEvZCgqHG4WpZsNMncRTuSqk1Ugx9NJOzKHe6KhpSb5k80DAn
	PSwRmicpx9v/0zM/TpUnwjJJVquEMm5TsVVxCg/DV6zOM=
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr31943214eec.24.1796060487966;
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr31943198eec.24.1796060487456;
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] Support dynamic icc voting based on negotiated usb
 speed
Date: Mon, 30 Nov 2026 23:11:11 +0530
Message-Id: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADi1DWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3ZTKvMTczGTdzORk3bL8ksy8dF0zC0sLQ1Mzy7RkEwMloMaCotS
 0zAqwodFKQW7OSrEQweLSpKzU5BKQcUq1tQCCexKDewAAAA==
X-Change-ID: 20261126-dynamic-icc-voting-68981569fc40
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=1608;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=Nn/q6QuPTTLaR0NF389gqIFP47hE2T2pBUZLGlFsEZg=;
 b=zgybhS8ZsBbh+RPVKauqotbTmPkIc5Vj1KTIKwITIJpcGHqCFg9GuaH3tA7Okp9DoLsWzO2ub
 kI37IogbippDk93U9Sq7vEdRs/fumUKj+n+e9RaGCEYTTKRgJ2SbWQQ
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX/nDpAwlG7uFp
 8pgXrY1l8rgTtgk/hfZGSV3Gp01JFF7pHR1OsSkT21Sb7ckB142udEaNcczsbbdKQM2c8068JQx
 0q/yqrdGywWFODS8EkktGdwfA7QqcHet3e5Giui1zOJZizUCS+irtn3mUYyLdnYlI4rhLQ938Jq
 I13liZi2er4bK+id1MRRwVG2W6+UK9rrzyCFif7GbUmw4myXGWSeHg+cq7DlYXJUWpFbNM+CZFu
 kUOdw+v2vujflV+ej+fn0uKGZ007eHrWMPsTUXNTWx16Tj5xsHVvKYnSo6woCJt9y4Ws8Adw291
 MamucL5/btZHNv0ig1ZqyNoHhN5FYy4cf2ImZIGdaxLa9Yr2c8gTZeeHbDwO8Nufkxb3XJTmq2c
 w8alSmfGxp6hh+bczuYQ9qdh8Uzy53FrHGqsXu9KYcKi9UbyLnwuculJPtE6UYy6/9qMHIt9efA
 tOFaZDD/TtF1OWx9ZUA==
X-Proofpoint-ORIG-GUID: QIMNA3tqMuauq90f55gkbjlpmNb2EBYv
X-Proofpoint-GUID: QIMNA3tqMuauq90f55gkbjlpmNb2EBYv
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0db548 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VcIqz7rIA9SKr9RYLWcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX2vSB82tpgSnH
 kd/q6rjnoLX90Xdq3221iLjHtIkq+lWn2y/l/KCCgeQ1Mr3lFmHzAtnvRT7W8QCtQOepM8YauUe
 JWzz2C+XY5i68y3hjQQT91jcvmH+/wY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

This series allows DDR ICC BW voting to be done based on negotiated
usb speed when host mode enuemration is happening. This has been done
on downstream production builds for a long time to conserve power when
in host mode and high icc voting is not necessary.

The implementation also is a pre-requisite for a multiple other follow-up
patches if the approach gets accepted:

a) Core clock rate is currently static at 200/240 MHz. This can be brought
down to 60MHZ (or whatever hs clock rate requirement is) based on the host
notifier implemented.

b) According to [1], the qmp phy drivers need to know whether the device
connected in host mode is a SS capable one or not to enable autonomous
mode accoordingly. The plan is to remove unused speed suffixed phy mode
enums [2] and ues phy_configure to inform the phy of the negotiated speed.

[1]: https://lore.kernel.org/all/20261106082716.128968-1-tapas.rana@oss.qualcomm.com/
[2]: https://lore.kernel.org/all/3de365a0-4632-42ea-8a8a-5a4765945a76@oss.qualcomm.com/

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Krishna Kurapati (2):
      usb: dwc3: qcom: Refactor DDR ICC bandwidth setting into helper
      usb: dwc3: qcom: Vote ICC DDR bandwidth based on connected device speed

 drivers/usb/dwc3/dwc3-qcom.c | 118 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 107 insertions(+), 11 deletions(-)
---
base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
change-id: 20261126-dynamic-icc-voting-68981569fc40

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

