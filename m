Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265073;
	b=j3XGS0XirjYf2EgdU5p4el5RuWa+ugTiUhGCqXDiUmtyHGJrvELUX7t1sU7lphZ0MWIx
	 An+BCmpLcFwnrRLdtPkwUKD3PRE2RUgaJVpbeTTYdLl4IzXBBxr28sncHZV9cNf/zNp37
	 kjUxXYUtLHr1P2w0PkcZz70MqaPrjpNArPBtB3WMATlDq0ioxj5I6/jA56nQxUZ/afYwz
	 kJBYgxnljlA4K96f0Dtex8oyJhdBxYm0vXGSWDoEfWqXvKRbaew3MSnDDZAb1jzgnzz/Y
	 0+RI1AQgt0CVN4FYHm4r8m/K2wB9hScGorzKgl7u2fd3wyf8wiYydby4aeRmuZoLjOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
	b=zgl1VRYgxmfgVHpATkUyN4uk0GO68/TDVIcSWDtVVr0+F4PXYRB4v9WztWtjCTfrPzEV
	 N+F/M1cn7Z0spES2bc9t1R25KNcLF03molxjTnYeSu7NI1PsNQGo6AA/0Q3IBAW92g8+L
	 8L4jDZDKiBNogs/SM+AcVpyJAtDVPgyWAPwEx5aQ/90wKNoqEWjvMtJl4FLJ3s4y0NIZ/
	 nHsXvP+4qf7ToZf/zkh6Ozx01ZQAJrYko0V2264Iwb/HGzEXfF/6lP2ZfL8hbY8RpKf3r
	 ZyOYWQVDZMxjGUda8LBe/Q33lAC1IpHh9TZ3/7Yv3n96h8/xppBVzDYSNcj2Ggftq2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxbrmVPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBD606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EBD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxbrmVPn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGArJ11862840
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=; b=IJYwYUw540k0pVnm
	oIJBxcR5LYvFnjFob+Qcy45B66FsqxtC2mOIYv1qNeiRrGhx4eQ0Wy1AmWdTVxWw
	pEDi389dsNwe2kZBztvfUwnF95ricI/liOjsvqtLGZGDcT0ceY4KmDWmAOH0ECbc
	QU6QcoVuhWtJTep39rWN9k/qJhYeyxnxGgxUEuSyCrK88Z2/rzRlNA6prb7DBHs4
	9aBSvv68U9KeX0NyY8+wBBb/54VSzzAlMXQdqw13vut9jj1ZvClc0BAinjgnIBMb
	0dNThXQpO1b8XWkBeq2fdzC5VuJRJBqBAznkXBupoBFQpi0PkfuhL8md0IqEgL7B
	oiz6eQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f98br-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so4172895ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265071; cv=none;
        d=google.com; s=arc-20260327;
        b=fdMklVVblU7IvDivoGuUjaSUL4rDf8UPPUKTtDgvXORHMeS3z8wb7y9lVHGZQtx37x
         0+KnfSo3mV+9BpKbK96iJSMZpTR1ytOeLmWn1BcTtKnd8WAg0uU0KMqIMZnkxFCRJvJY
         00oOJRLfj7NfaOI+wx3aNYb4jEPpIvlFyLIStaDQZBreUt/l3wPpsry6Cjjx+mkvEW+h
         +uP4+K1gaGuh6Jj5+vcUyDe1g9JBIKE4fuRoc2VXxl5qhIMnnAEMkRT3P3iXy+Qi7zUO
         X0nYvV4Tww9r26mp+fQY1tcjUhK9TP5pE8+RA7tAbOQRBlFB0TbzHiWpyHmXbOBl+gkU
         naTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        fh=fS8cfbtiDBGwNorUq7umrCShm5DKWwRdzDA2WqiTNWU=;
        b=FL8YB+BxIGIKZzn+C23q0airMaiJqOM13VXXqHpfQcF3CvqXFnTuKXA1V+xSu8HkKG
         HCMxBhTa87uvyBBN5aN00lQmWUTazFZ9PcbuHeJMQovOuJEKsbC6O6g49Zkx31DqCPak
         bB4eM4Bf5YzldA843SdCw0JMxyRSopTDsnUWi8W99Sm7bAQ5lOD+Lr/oIGG9Kd+6VeFV
         tImbJK0Gg29Wtu9T0KV+20ycitw2UQryhoU9snzKR9A5r9o8kVJD15t4OC+iJJa+QVU2
         WTWkHP76Gp//Oofx7SSt2qlXpsgUZ2PPFZ7UOjjPKqz2re+3ClI4HlevE7+U4TedbFpy
         F+SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265071; x=1797869871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=NxbrmVPnrIbsv8s9Tf3IiugurLHNhRtmeqg0T45SlrZPQ0ThG6s6+InFR4/UN4xuo8
         0jNolFSI9iVn4CY8wb6vorXC7DH7NaZOPVOeWsxZlLxf0v3PPbHcLjl+IjRny2ic7prp
         zhACULLSaH0Su4b/yp18PIx0bxs2Fas4s/npNlFaVXkdvQNDJ8kEMqtPP2D0LMH8zbAd
         3Y+JM6gkwKA0pLXEkr3uimZ7svhNcQx4+swo4UC0IYNCQ1rlqAmHxkV5zYSd9mRfYDjK
         RGx4OP6Ny7ZDrTn8q01ijc5LuFyV6G5Vm5wyuMpKV91Fum2OnSccXH4sS062ep9QSI2d
         Ezdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265071; x=1797869871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=y6LiNlNyZVM9Zq0ltFuyLxe9KLmcVTzalt6qad+8tPzI5r10yyQhpSmzdQe3fWgVOx
         qVDeUy3tfriQRqnd+AhKEEJIx3mXm42x1e9z9jq10JmqX61MZYluci/d/60zsVjS3ln/
         NCQEqq4b5LtpegRWjyAAqD8H3SzRc7C4WUpf7i5BvcrONpVwdgMtswg0jfKtPRBKh0Q5
         u6ClAsvoOXJPyWytUCplagQasLRJLSFvQTY/eUeodb5YeNyQB8I9gCZgr2MAXUuozI89
         UmITy2gfbwX7ikdJpgT4y+dwKAr0av/KWPHJZg8M/dnPLqgCvVL7rbul7Zxhuc8v+C9F
         XhQA==
X-Forwarded-Encrypted: i=1; AL+hErEFxPMDSN98J9LnXcCoag89L9Ewf0PJTiUAIR6J8KIjiGLo2bRU8mYQUX50YNhnDXUfL8uEyaTCMHcr+rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf9IwkFPWerujPbHmVSY4JjLH+fmB1s/5izFbV8NDFZWt1PDAy
	4L7YlKqTAx39NxcbdQpNLeuOU+UAQhI4Ro98E2hdpwfdMPw0J4CY/i82JnzILNPWlYM4flL8Ob5
	OIEYU8CftjP5uzXtqG8uvKXEsIc+CjisyBQBcvXHI8m2qOGUgvmoEYOPy7p7hgbgRAKtiqFjdwY
	s606Rvl1GgAA7GYEZAmys2dG7dPwDYqdVtr5DY9ffeaw==
X-Gm-Gg: AZFdTZfwiFq7xtSU7OdYkgTVOjdrDb5tlVEmTenKRJ0SMWOtD1gNXdqlmy7C2wGjfsK
	VlUKAdqDgvg7x8odQjzJAGFtPMX5iTOvoiV/NXqYrq+np5upcAOaNyzEf99LvqfMgbzccwJljmk
	nIolaIn4N15H+JBkNAMDnHCBiLHEHfk5LT0rVjHPAU4A69iTxLXuHkM4A+jL7CWWfjSlEg
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f49f519268mr54055255ad.17.1797265070679;
        Mon, 14 Dec 2026 08:17:50 -0800 (PST)
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id
 d9443c01a7336-2f49f519268mr54055045ad.17.1797265070255; Mon, 14 Dec 2026
 08:17:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
In-Reply-To: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:38 +0100
X-Gm-Features: Aa3M54pjT2shMlVV2I9A9q3GcFPibFfU1Rh9F_1RGyZaZCBKoACxKJEUozYoZMM
Message-ID: <CAPx+jO81et-Mz7pOQor0MDKDEDQqLzkFHQooHDhZU_PHtqFpyQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] mmc: spacemit: Introduce tx delay DT property
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Long Wan <long.wan@linux.spacemit.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXydFFkjTWq8pT
 FXeFU0UnbRWTvo0RdsZIziIegjVKvnqYNU9dVt9Znp6k4MgZT//t9g5DAtN20AVxHtfUCVaSiSe
 lQDfeTlb2VDFK5/PpK+48U4uH3ZWCZs/aKYxNxMcb0d1I3R8vRTfTufw8hnBn+aVqXfkebq1Xah
 hhixP7YgB98vKUo9J6uCfkbRSQVbHEwwPVD4rad3DrStElnDjHoIEqq2ydFZsO9deOcw2mv8+D/
 fhsB0+zp7QkjTzamOD+F9LSZpDMtNBS3pCMW4nIoHURo393Xbiwq3DMlmeZzvCLaWfu8MtddbjO
 7F3fv6iXVDFE5SMb9F6QihMFJwF5VMbhQtzXTt80wTDAsY09HqcOtal2Dgk7qhicjifRxl2E1sZ
 2d4EHCEQOI3vMfVKXCE+BQhm9XpRu8HtFSLOUS5QPtZDMF3KjcySQvXNFZ1qIw0JBiEW118R7xV
 QscMbJ8LYuD8mUWlS2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX5ReWTM2dUcAR
 J89KCDGOPsU+TUSM8QWqc0t91w69NWy+ib/4Cf1LKFXnOF6NTnvliW/z5AogfXj64cdAxhq31zT
 Tb7zcKXfwlbFoAzWmmbsubVhDBZMde0=
X-Proofpoint-ORIG-GUID: 9NJTwFxacyodeVUAkv8VMcte5rqilhC9
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2016af cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=3A7IWNpJ4ZjO_9sgaSIA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 9NJTwFxacyodeVUAkv8VMcte5rqilhC9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Thu, Nov 26, 2026 at 12:04=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> In this series, we try to introduce a tx delay property for SpacemiT
> SDHCI driver, which used to configure the step count of TX delay line,
> it is needed due to varous hardware layout has different tuning settings.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - drop the idea of introducing a vendor clock-frequency property
> - use type of uint8 for tx delay property, and adjust code accordingly
> - collect ACK tag
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-dts-v1-0-4e79=
09cf4233@kernel.org
>
> ---
> Long Wan (2):
>       dt-bindings: mmc: spacemit,sdhci: Add tx delay property
>       mmc: sdhci-of-k1: Add TX tuning parameter
>
>  .../devicetree/bindings/mmc/spacemit,sdhci.yaml     |  9 +++++++++
>  drivers/mmc/host/sdhci-of-k1.c                      | 21 +++++++++++++++=
++++--
>  2 files changed, 28 insertions(+), 2 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-dts-579b17b1e205
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>

The series applied for next, thanks!

Kind regards
Uffe
