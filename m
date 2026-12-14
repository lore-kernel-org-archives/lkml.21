Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244299;
	b=f1di6EGFPI3MVzo39RZHu6MXnXhg/u307MfqgThoiFDGxBPEPyByGRc+nyiDKZ4+7uTE
	 Xywi024wGqgi8uAVF9tvfuRO7k3JvP1ZCvrowrU/APG+YorQzWQ6s/Khtv4PUaQ2jBkON
	 0F+ujaZ06R8lAojBLn7zr+eQvx64xf5AKiBCZqWq/eVqoeT4T9/nWRy3p9zHIEroQzrjJ
	 +oUDbPdcmpP6nCg3Vsdmh9VCsX+6ZQLmPYucrucl09KbNibZafb2ZOm0iQuHimA6emyFB
	 /rcvphbl225524xGAOnX03Ut0WAdHclV1MidflCUQ5HbOpPaOK6rUddWXdDBpv+maLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
	b=sLldIwW63AWdAs1oo3sbdEbPgiXjd+W1uhjtnGx4QGiERZ4P8LZ+gDbDDy4XAxWfx/Au
	 eUt9n505y6MkjzrY25InkqjtTA0szkRrri1Hh2AIG1l4gcwMMh366uQGoBbpShYMyufF1
	 FeW8j+o9xb9mg70Dcoq//nkb48dmu/rfQvtryKwkbkoXrEeM5mkxupvEouWGRG9wIzmgN
	 VFIOcwoB74N/MOkCInEU69MTt0nHGcJ5+9hZQyHiMGAifrRtB9RMl2qhidPFAX51bZMD/
	 SGzWIWXmsRHFBVXDJ/xQjeGZND9f++KQPX7eb41I+NZRcCam+jtc3Ukwop/c1ITC17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xeua8JDz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZqhWD7c+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6815D606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6815D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xeua8JDz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZqhWD7c+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V2PD681388
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=; b=Xeua8JDzWAXAvJ25
	Tk7oJrwOl3BVT2vJj2Gw2OpEsv8OSFW4XQQf7rsh2kDjr05VcvLUHOxQ4KefQrZ/
	KL14lVODwO1ITeGf+O+4GGVbDke7MKuEp1PGTpY6g1aMGB8APOM7901XHI6ZqUpV
	VwWQfQNh777RXQQQto7TgNHeA3IDZGhku8hFqeVg/QeutcjNAYQOgX933PHACGUx
	LDsIC1/S4LLyjfOYYQNxlrIr7ZJll8m/a5OUL4si2IRX/PsVabOZ+cmmFYbg6cgx
	G3XQxrvrljvfm3DfLOxdS1ZMORCJkTW/fnGV7HyUhEri+cd6icK4vNL+0nSsn4rb
	AmLNpA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwhat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:31:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso3808233b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244297; x=1797849097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
        b=ZqhWD7c+jWhed2dZ00uAcRJ4OB+RIDUwQznNl/0dNUbo6L96PNrALO5nZYIrKtJLFp
         nN0ShTb+2IaJNtPqO2gfKvC9ipO6Ow/9ZM/xgvDuEWOkmw6WSK3igzjZmsIiP7AFOPQr
         2Q/OSZbGKhQJKq9VPyrwfsTcF+pZ862Sc/ujvzKIBVftcWJ8Z3C9+6jq9gFqi7NjUIGN
         4yrLSPAg3NxowmXVNL0M1vUptxpufzaawyC6WOXoFAfOlwAx+Ogl+8sIu8Npw7Nfd/tf
         vhSOe4KS/rtD/03GA2FDl75bStTmQypjoUfJz8KtrwD54rbG8KY77TwOYxz19+Wo1NwW
         uyPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244297; x=1797849097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
        b=NymT5N564JQZFWMsv25WA351aot7FtVNB0Qw26vCNMhuaKGV1EZBhEb6yptnUPr58t
         zk7G/JFpKzW2BnKe2uY2yLXHq14YCx+sKWXK0Aanlb6tqlLPRyJClnv1Ld6phE2Sii5Z
         IflCJ0F08i0EnddEVCTDYidOKUu/m8KyX8O9s6+KN9LuKxzYCCkNZ74U1s4Etu73YH2I
         R0c8rsmbR5DTeitHDoGbX23SJDjiAxmouT2z+IE005jg15goLwBhU4lKrhqGB0iIbC21
         5+TcxNccRAoUJAPB8eAa18W7FzKeXmQ/+NDWyRjP59YzoY1aFdXk7WWITF9H6fVfL64w
         xMpA==
X-Forwarded-Encrypted: i=1; AL+hErH2sB/cEkCzkqvcRGgUHtGhtLIOf1H5eQoianXLcTFlb/lt/FZWOWr9I6u7pdiC3XN1J8TgxB1cmip+CUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlAJI0QdVj46IRGaZXxcot4Va+eyK/UE2Jy0FWtVj2gXXal9ek
	rB4BK/4Z2ezqDT4r6Aq+YMA5B7RNgpXzeNbn7JXjNwIGvn1Jf5Yy+GuzGgLB0Q3Xs1nmbhAclaV
	Ut3pzZrCcb3Y7g2ltLigGPWup7PeQzHJyeUW44ghd3B4dCCe2g52qyD1LjIlLWO2+aBQ=
X-Gm-Gg: AZFdTZcgYMzaPQILBnR0Ml0Kcpzwx0z7o5aP1cQuJiAtAG3/PcEdwvsUeRKIOToPgLU
	xTCauvehlyOl1UQVgf7vhOSiilf1wUIvc1Z/swOM/CGrLhFNdzdMwkykZRZs5tfeysFxowE4Oy8
	Gl6BQvA0AytWU78P88FwVJz6mlo+L+/HBQODLyffb5mPj1yp2Y+DICBNXEQF1lnJkXI+o0S+jFX
	t7Cmf62ClqCpmbpdbKNEmPdJ9+ccus5DA+Acw3tClgOZhh32iDd19H5FGuECI9U4nv6vbzTf+QE
	LsyhXqHyKr648AzmENmc7iA6OCkJkzU1FNV5h4p2jpLk8gIXgzNuKJXI6sByzlJ65GkM1k1qLKH
	JGqmji9qJYf7IDE2ywaDmdn2frsyV3c8qDVJrC4j//TcbziFkVTYGwCjKqfpXVpCbxA1B9JpLR3
	xcSEWA
X-Received: by 2002:a05:6a00:94e3:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e9eafa0101mr4005743b3a.34.1797244297128;
        Mon, 14 Dec 2026 02:31:37 -0800 (PST)
X-Received: by 2002:a05:6a00:94e3:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e9eafa0101mr4005730b3a.34.1797244296722;
        Mon, 14 Dec 2026 02:31:36 -0800 (PST)
Received: from [192.168.0.4] ([49.207.196.207])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm3256152b3a.4.2026.12.14.02.31.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:31:36 -0800 (PST)
Message-ID: <f43b2bd4-bddb-42d4-9a58-56d02063353b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:01:26 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXx9d+Wn9ttElF
 i9cAM0VMmtN9nUUcA565TReFb5jZo9jEpTT5vCtfpJsowKkxkTH2Nd2Jhkdp3ymcagSs+G4DRAZ
 VkgEIb4rdaO2fyhTH6VqWyBblvveO2o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX7CH7EhtGJZXa
 GgS5qf99t/wjOpMzXtFc0Awa0gaay8mQEQJUyiUOeJdZmVyHH274nk7oqWILEzSAISBNxfrUO+j
 dU8fZDHmwAS4ZLprrfSuutuiEJ5IVL4PJ06Kq9zhlkh/EvXruUY/2JldIcR1ftZSXiL2YjgRrJ+
 P9RZTDSCZvwJT8W15edBNUeuvlmhepTeWDX4thD//7usIPXKQZSrmG0t5YJzvW4H//qRJLy38hW
 rpFKeo85RElG4CkOG0ZnlotdGmaO21oEfTPsRwnIs46uIALtH5Mj8aXxpUnQjmn2P9i8lv/cjtD
 LLiR+30mwSiYnSw108cnuYNM8tsAEfaVAVAIDmhZ4/TQH0ZwXDJYU3GhC7rqvUDIflsXCotsxCc
 Lqg96jT7RMUUV4A3ackohyz9v3ofdyOjMi7AZ1yhp7g2APFzzibEVd42/z21m2FuR/zI30DK3ve
 wEBO3nX0kkKWp6rLmaw==
X-Proofpoint-GUID: FM9ofe40E0WjqLjGYfAVpJAST7HjSfHm
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fc58a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=a2z+93w7uOJ5+kG0VH0VwQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: FM9ofe40E0WjqLjGYfAVpJAST7HjSfHm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

Hi Steven,
On 10-12-2026 16:37, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Although the changes are relatively minor this time, I
> haven't kept the Tested-by tags as I'd appreciate it if you could double
> check everything still works.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

[snip]

We tested the v7 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v7/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
