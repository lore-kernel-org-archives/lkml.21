Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541331;
	b=NXXIKUb+0FMlfu4pE/QmB6x4rq3qibG1yRCdsSUsEH+RvOO4nY2c3awmmTyr2qhstqhS
	 Zzr+bdTuQWjD05GdYIkraUvz8HHaxeZF04FKsF/gwwjhWmBf5eJoPNQK0/1JBMXEykkkX
	 acRb5DEuvw485JG8kCcmpx3IxLsCk/5xmZ8QGW19qRGJteZUvM9ZvWiRkr8AJ5BEjB9BG
	 LOd/e8MzlhLWpuxYPG67Pptj5TwiwO4zg6YocPbB6wItONU2jw8w5C3qc2TLPUWKLGsRj
	 qS+Lq9gUi9jWwMvE+FY3lT/kv8s5zjZ2oC+KuiprOEmUNR/tDK7X90A0aHFHGtvtvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
	b=Ho3F7/Yqw0V/MwHiVz8sfPqSJnhJIajz55e+foStJNvNUghhYIpxVS+LtXbsF8RCl0KX
	 BGmlLsyEB4DCETUcI0X6PgUYRKDNyrR/Bpjb72JSI1yGM7UC+eo8YqkfcEIacNGed/5ZX
	 euslIJY1TptSqnv4/us21JaoAP1gpd2T4rbyW1+yte+2vFUULPu7kGoIjy+JLB/izlrFj
	 Z4xwm5qFKfcYessB6NOl5q3dpUOKfWMImvGapQob8/1WC4ftuVcu4ZdeNPFRvRjKvoNqR
	 pz4cFxbkU3S4yVnQU7v/kbz/RWxdTheM1dZW4Co588mp8QgnKDjD8VJYnhIm/6KXjQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKtchdab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE621606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE621606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKtchdab
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kD2g3678605
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:48:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=; b=cH2eELc6AZ6BZUf+
	+61aEuGTIAJYQBcVYRQ6Rm04bwCz8oNjPszYyH9F3vkbUx+TtwaaphSSUldqbpp1
	aWUILuN7Vy8FzBV0G8+0AIHfszzP1J+UhpPMXOFjXggGp9FBN/ohURqZGa+B3wB2
	Ci/+v9sgClazpyTVwIPzt/yKICKa0J9k0iohIXw6q/TMZh0CPCUwouO/FkDm/l6h
	Dvr1yyrpmC9lzFYepfTNdZdaVHrEoa2mhdf0/IwuN/6eM3o+6SJtOx1QANFmb/E8
	Q75cSRaZzKjBwQ6Foy6aiOPXT11+OMITe78w5C0mLKL0wk/OI/MQD745L0upKhAW
	LZ/XBQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqavma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:48:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso573285285a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798541329; x=1799146129; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=IKtchdab33Rhq4HvDzMwelUghbvJliKgTQXp+Vk7LXknTmhQIi8x6lh8jj5pSRpEZr
         P5wQiWY9RaWOlVBgXrpwA7sDWbdatbohRDz0aXia5GX9NLTTOnQvYDXBS0aGzG9w6Mr0
         LNmEzyMYKFTqRd1BB7bvuS9V2nv/GgDryS0u1a+WKOpCAPA+6yeeL1bNGlg30QsfLdw5
         rZ+l/HaucrntgljL57uXeHrBO5PZRVPRxZnBg+mrQ71i3BWToqttnX+GeuTwGOav5WYK
         CYem9nu/PQIayuM5akP0UWCo8CQrL8wvlSy0Ckv5rHIr0YJS1BGrWBb3ZHnP/VdqjThe
         MtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541329; x=1799146129;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=jPxw3kgYC1vt8w/x686nZ/2rdwYNvhL5Y9eseqSdsT+jcChVsvSsfx+4NFfDs6LbFR
         KB/JtNHGDjwBuYvXFGdlaQWFTEe50wNIILV+9uo5pNUqE+YyLdPsKs/2B7BV0MSQgAtp
         xEmT80x5gJuwS1FIA9T3HdN3tU1ht1LtcH+50rXm3o7ZvGADrDljm8Z8m9K4WfPXEM0H
         K9CMT1tLI7R01xtctiIukY+URIuoiZhHR1jetXoMD/KuL16kLOaTx85ubCsLsxQaUian
         UbxdqKpRJ8zBzgWuBnK3bdCdigSWo5vmDi9xQEzN7DozdEr8PaMQJa6LIAh9mR8l8sUX
         Rgrw==
X-Forwarded-Encrypted: i=1; AL+hErEWt76obookzEP1oE3NHxqLS+78zsIsAzbpF47+kL5rHrK+olQGkT+pZvhLD3iBHHCts2vLsAeWWCB0nK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM93TqlP65Npq403qr2VANU0aw8kmMrAWT4yX2AYB8SzYmwKkZ
	1wvZwK7+f6+ukShAiZADTKsDx0QlGH2RlbL/Zz/6jMKTeX8RWo3SjVrDHHMxB67z62GxNcW2er2
	8uWuufDtm4XKJjywIpuDgvVietbngfWTfdIzFG98jO3RcA207ARSv67IoX9VLqp1Gmkg=
X-Gm-Gg: AZFdTZcomzoXI9EXkQj2KhGNDNLqZ3xtxC7CRVGdgsDXE5QgOm5ii+QVgScppGtYTbe
	ysUNfYLgk79K9mUJauE8JE+Mq+p5/mu5wevM+4ltlOvSLrnOsct288zLlq5LSiHv8uUKIHObw/L
	fIQt2h3CbD7Vj6t/E3F6+nsg7OES+0gre0Hz5QdiKVUiw/+vkiy0hoAFLmIvJ6w7TYBEhnTxJgV
	qUQi8QB+tCLMSkMeNQxXI6xwwm6DS7ShpviheKBGTT1H1HMEUeSdZqQD/HSlHGG8yEF4KPVPdI0
	oa3ROtyZvOWZM02JmB1Ue1/WVk7big0SdsDMHCCB5Sd5qA2eeTwikv3WupLBZ2cinDI3XEP0ebc
	NCCH0toRsqYzZgz7oGhRyGo5LJhGS/XAvzgTf9W/dqxCiPW5CLC6wYI7mZYrYpwc+zOoyd2rMTG
	qaI98JpoIim+1X/WYbZEsJeOs7q39m7FZohI9aZTS9Z7XvXgqxGnaL7cI1saT3mH6YBbc2UsbG+
	fzizL4=
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110146385a.79.1798541328983;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110143685a.79.1798541328532;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm67383638f8f.40.2026.12.29.02.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:48:47 -0800 (PST)
Date: Tue, 29 Dec 2026 11:48:44 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <azOQDCIs3PovUFo4@tern>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX7JzzCtF3aG3U
 NjbB+uSXMIJSPAb/rul0O3oKlRY9nm3kbugQ9lqfNYzVzyNuN0G5mKCp9PBXC3TPvddzSAkFSRe
 J/FufNnHO0K5SCQLWOcKq8VSWZsZ+Gjsykg/GyQieOgoMR++O58F8U0naaHM6B0TzWjDpd7DqJO
 18ZIRDUZaNhaQNAUwyQUVaxhq993q5eeGYkn9uSgmFjYJBWotD1iThYyKtCObk7BLopyNHeO3te
 +efm8lLSN7lwVYX/gBTZSd2xwBRskkn4lBhUhisaCUZBi8USC7uY+GKYFj8z0uFS4ifLiy/qn29
 puItDu8IGVrK2VOhkESopfLG3iHxuQW2GeYHa+qVVbiTNkFpADqRLm0odNY5oSQ1O1HGaXz9YVh
 PeS0MT92f29MV7HKmEKfISV+nwlqU4SBbO5mEOJDZWNBWjg0cuo4+7d+TGg+Ixc/ixoqPtYDgTl
 zu4I99dFc9FBzG2Qzqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX+fk9XmQjccqX
 +thcdp6gKQ85f9lDIoVmsKrdvqwDqTI/SuSOM401FSuiQ2TuFty+qmoVKNcwjNyqZnDFnzDxD4J
 rgcA+dTOyyu9p5sW6KIxDpR4u+Hitng=
X-Proofpoint-ORIG-GUID: gO01WH0F55s-pMyA3anG_3rHj1FITiGl
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b339011 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=U3KGN89A6gPYHXKV3VYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: gO01WH0F55s-pMyA3anG_3rHj1FITiGl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290042

On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - interrupts
>    - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply

Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
made optional in v10 as well?

On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
to send patches to A14 DT for the PM8010 that would omit it, and
dtbs_check flags it as a missing required property with the proposed
bindings.

Something like:

--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply

The driver is unaffected: it registers all LDOs regardless, and the
regulator core only resolves the input supply of an LDO when it gets
used. On the A14, the PM8010 probes and registers all its LDOs without
vdd-l1-l2-supply, and both cameras work.

Thanks,
- Loïc
