Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055355;
	b=3pNsIE9QzkbLQXTPgsYMcc0CaSi4w4E5dRd2XOum6u+Y19FXOjNUHVDkGremsVBj3QpS
	 qohTo7+wtxyJo+zSr3OGiCoBSRHTWz62aRZQzVOh4E5tVcDh6g8hSY7Nfoxd+zcJnTwam
	 eYtrLg8TES5qnKz118oLsVUhPMfNX46PBbhFIJdvk6BS0KgnAyJ1AYP2MkdhfU4buu3pD
	 AFLShU6qppa60MVxrpJTFGiTSeFOjnkRU9Rxqavb/M9DD/r/5T2czNgkbskOaZ3uaef0C
	 kW119NWk04/uAksKAwrJ6ErVSAIsDPf9w3hmaSJ01ulxW3ezUnOaagTWoAJasotAeaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
	b=Pg1CUNeovB1dRTZQ9YE1SAfVE5SkUPjS+8lDTNwXVMNbrfsFTbDTWtatNq1flYQ+6bM5
	 QoDwhGGsg3kXApSxyplRM4/crQBm8I2OEWe9XI728XK+ZSlEfN+tYacFdyYt1lJvQdAdz
	 E31+orxMp3smo0gLbTYygKdMVQYajYA0I6sTfFesPpMRs9bc5QKQF6Ql1dmOjGu3ONncG
	 QfOep7ct+HeR5miLJ8jcU4yhCfSgQztiJ33tfv1CGha74przap3s2680RfRkSYO6KgdJt
	 3R8nV/4fHnZ0pBpbJCb8a+gBUZTEb/fS8YkPKeQyS+NVLBu3lU0mo0F28lxWMYFvwwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyCKiuQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIlIVmM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A187E606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A187E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyCKiuQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIlIVmM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk04i2556824
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=; b=AyCKiuQ+QQjAQG74
	U9jo5xKP+4ysD66gsSq2nniOiur4xDORUT0F2JmNKXc7pwevIIJEKBKowWGdpLeK
	cMzXeVK1iO1aGA+pb6kS9nYRY+Mt2TOmE/rSg/kKgHCijlqGq3OqRqOotOG9zrXB
	fde2E7u+hzppsDE2/FuJnQinQ/Spv5sfLCY4K4YWvfC8KdBoPWYN4iB+X1W7FUSm
	5pjEykSB0dtmhlIsHSWcW0ErzgRQCey7SqpqZDfOTidmNdOvyEGlz4V4jJnIg+P7
	1WfnqhCkQIBfQVPe2XPAGTTFP+hI0HTVCbLl//ZsgpzUGvvHv89zAAIcbHNiBKwc
	LC1idg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wft454-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:53 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so8658556b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055353; cv=none;
        d=google.com; s=arc-20260327;
        b=Fw4h4/Mg3aDBfBgySpkd4pJbXW2WFNEgtcOfsZVvIYPs1wYOFPVCcXu5+iUgKe4Tqw
         XCcOE28Ulp14VBnTkkpgJhbbATl+oJbbQfiSOyFD63pKsl69eaze8nXE4nXCj3dDuKMN
         gVAWTJCg0KWnuII/s659KpVrEk5sZ6PkhckHQVs9IA+sul+7J/rt+syCfA496f+aZTMC
         woCN4qEbOXGZhu1lQB8zQgX71Sbv0kjzR9Y8GulRDagdQFbRebyBY+fNlc5wRyO0+bO6
         Khcwo5MHF4alHB2xfd56aNATC+EPNxdXRykMxKGanizX3zIWHVPfZRNwGpdq9LMaXh6S
         Wp0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
        fh=EdJp+MGsVLmP4AaAG+g6OoAnat7aomM7zH9p+5LdPmU=;
        b=sBJJLQ3E3+5cbP3THm0Uo5bXRgfc1qyCSSPJsQra29wzVUlZTx7PrRvIZgbek6VP91
         YuIJNYiPVvRd5m69SE+Kb0OPzKfURbXk/1i0CrjVsOb2u1V/bw5gtfLxXrn2CTZNCElR
         qhDC8A8M2FBiLTZg20Fh/IJF9l048e1UybXRCmbRsLxZw+/bqMqlwjjR8PSk7oGIV8Ik
         l0Sj5WVRMqdc9mHjgLVuEEkhE0DrG1egip7HdT85EuldfsUgtJ/RBfG/VT2htpxRBwTU
         I1w9E+vQI/jaNCjRXeQTyJnz5CMDyy7t4sk2ZJaUBO6SMHVKRrNIHl78H9en/nh49dcb
         i6hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055353; x=1796660153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
        b=OLIlIVmM6lE591+c22p6wwwqD4lGW7hagr/VFmC3rgSrKwMmHPBANPxJMdsKU1KQGY
         UkynguoLPga6ZwqHjuV3HnN0AYbTRn/goojgOD0Rj15SKYu0UviDxFm+nysZhL/1kwYY
         u2XneOb0AGahXzIlps4vyEZtktOQRc/b+DQFxXVRbxj1zQCrvN69p26yaqg610V3wk4E
         9VsmII4V3q4XGBSjibh2e2RZFfPFuDXx+ddfzTna4Q5idWPtys9qj0V8LCtXUq0Ye2+/
         eto5dnZqAx7gPQ3BbB/h7Wzo2caRiwRR6ycoCuNii/LGmV7u7/dTJVqzdxL7rMgrFhV9
         qKiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055353; x=1796660153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
        b=IyzGqQARR8xSoOykflk+p1/2A/2e/d0k/HhIluDwSdhkP+42g5yDm3tZRwBaFsz2MV
         Sr8N+gtGh59kWES/ps3RJH6P+Vzsv10gMY2SBNzC1yPDYiRr9kpx8raNZX6pRry3OgWf
         8PnRMZcobKhDYSVN9O0NPbwtLZGD2RWMjyV8t+ZFCAGuhNplLOrYNj7/S1h/nZTqZLb1
         khtrabHzIM0KF5CN7HaZHXEM5aVHXMpDDkxyx2kjp7fIxiE3VyPgE7dwsYGARcHA/xIe
         UG+UCYHjbDfMXYUsCTo7n9ihJk8JbR1Vr2USOV5A8GlF6V/qdVzEYYYI9sKm4/DrE24J
         BUKQ==
X-Gm-Message-State: APuU4Z/8tcf6tERjcHv06FiErhIhZbnKeR6uXu7xQQscVgrUAxz+611e
	92tJ3cXkb2741aT9WKrvU3qzTYCStSc8gI0cdrduXPIjMBesbx7kVad5C7tfJ9s///omYEiIYUS
	mFBIe8lb60Kg9XnSjAygAbLocELqkB3IZKdH3WWhYqAbgu4DMue1rl7TlF1xOuOY9VAgsc6ZLEg
	jYK2LovZdxGaK8TxPYpHOcdrdX4v/4UEWqFmXApJRpMA==
X-Gm-Gg: AZFdTZckFkfUL2NlnEhSsPpahW6vIEF7fWc2R8Vq1Y89pl8P4z8eLO6sLSJQv7HI/Gw
	7kRc/KeruhM9ySf0MuA+RJY/zig1eY1CGgL/xGowgUFCADRmKnVeSSYl5tGYev3+Mu9n5VNjuvX
	QGRl7rrNQmYjD5hBCLjbmfpMjqK5SlHnW1SccYzuknhLKoQlFo4ZHc3KLocQ==
X-Received: by 2002:a05:6a20:c887:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-4014d360840mr34657321637.47.1796055353252;
        Mon, 30 Nov 2026 08:15:53 -0800 (PST)
X-Received: by 2002:a05:6a20:c887:b0:3e2:7030:9080 with SMTP id
 adf61e73a8af0-4014d360840mr34657277637.47.1796055352733; Mon, 30 Nov 2026
 08:15:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118091319.8268-1-stefano.r@variscite.com>
In-Reply-To: <20261118091319.8268-1-stefano.r@variscite.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:40 +0100
X-Gm-Features: Aa3M54quemO9f6ZMB9DeB0LULuKYCNWMO4ivlQpvI4snJ667LopSMa9-Jt4S0Js
Message-ID: <CAPx+jO_2yMhjmFST7-WXj5G-WJCXwg0=sy0mGW9-4EKA7p=CKg@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] mmc: core: Add secure erase/trim timing quirk for
 Kingston MW2816
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-mmc@vger.kernel.org,
        pierluigi.p@variscite.com, pitchaiah.p@variscite.com,
        Stefano Radaelli <stefano.r@variscite.com>,
        Ulf Hansson <ulfh@kernel.org>, Jeff Chen <jeff.chen_1@nxp.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Hans Zhang <18255117159@163.com>, Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX8M7BWAOoT0xf
 XTO5mzjrwgNIY1wW7UorUSt2ALkgdkHg1BpAFcoowCwwkXEkSnJdqP6N0pI2SXKGp8LsvDAjEYA
 U2UyNFnY70KdveIwd0vPhwXZR8PulEQ=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0da139 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8 a=cMDUSdu-AAAA:8
 a=ALSzQ3XYvoQpG0QsZPQA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=QRaI_VI5Kbc4sAalow4w:22
X-Proofpoint-ORIG-GUID: O5ciarcrj0QyWrtz0Vj1z3PQJ3Lb1UVC
X-Proofpoint-GUID: O5ciarcrj0QyWrtz0Vj1z3PQJ3Lb1UVC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX75aHW8AW5cIq
 VCK2aly4zHFQeJG0l+yeuebw3gHgtNqeZHn6FX+sqRa7ZwsyxG6sycIFYlVH2qZlL5o9Lo+MlLj
 bKvJCcL+dUfgIvpGiGzdlkLVD8W044aD9RPvfEuX+KXwRTcdbLMyAJ0ENwafR5wKlyJIye7/s25
 3L6F+fe+nuzbmzK27C6ysWVSjBbIwtP5PGggWSXiQyfRnkUTzhX3NYijfvnzZXE9I2TndaZcWEB
 KCcWzt2QJeRBeVIgbRhaWrJBr4MI41Mcn+kTphHAVVbPAUwJydBQK0c4dhw9RFe/hfgsNOSHNlx
 EP17uuyMqNZtx/gTAbY7QKDIiuzbY6lDqy6VoQMpZq3cqbByT6NO3x2hB0hehk5FllfGdud+kNj
 y8G9Rhkbu6dFQzunu135qGPKztlcJTkbcp0AJIVsTZkmp4KaS2Q2v1bVHHvM/s1dddH9LrjTL7q
 vBocFt2/33QlHzOhTdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Wed, Nov 18, 2026 at 10:13=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Apply MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME to Kingston MW2816
> eMMC devices with OEM ID 0x0100 to allow larger secure erase requests.
>
> Co-developed-by: Pitchaiah Prakash <pitchaiah.p@variscite.com>
> Signed-off-by: Pitchaiah Prakash <pitchaiah.p@variscite.com>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/quirks.h | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/mmc/core/quirks.h b/drivers/mmc/core/quirks.h
> index 98cb680e3ace..b25592d70da3 100644
> --- a/drivers/mmc/core/quirks.h
> +++ b/drivers/mmc/core/quirks.h
> @@ -161,6 +161,8 @@ static const struct mmc_fixup __maybe_unused mmc_blk_=
fixups[] =3D {
>                   MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
>         MMC_FIXUP("IB2932", CID_MANFID_KINGSTON, 0x0100, add_quirk_mmc,
>                   MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
> +       MMC_FIXUP("MW2816", CID_MANFID_KINGSTON, 0x0100, add_quirk_mmc,
> +                 MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
>
>         END_FIXUP
>  };
> --
> 2.47.3
>
