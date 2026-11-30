Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054228;
	b=mG7KZlsl7zsmQt8o0NZlYtfe/XAbqHtooAGHmvawRorRHBhL4jwJ0UnCCZBVWkRVG222
	 T04ehdlLdcIhIIUaIG49SOlRKgyv0Gv3l73/XrWbdoXr+anyzQMbLTYXQEjUsGtU/17Mt
	 KsTsVaTTEdeB80uNDjA1nEXP3YxaYc6CKOWgGpQYAFzt8cuv+DGFW9MYVL555EUIm6t5H
	 Jt65WFATHRxp3v2qRoYQoPd0ZxmU+dxcLQVR/gHqDn0qQVLKHGdvSJ65RTIWeHzA6L5Z8
	 mJQnCIaYNTFkViZKkphL3FJsD9DruUQesVNMlMEJ+vEy04CjF+ge615pdhJfhX99Rcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054228;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=lun+dOU401l6PEH6Ada2/63dacdWV2wI0RLflBWrTiM=;
	b=ilfrmdRUEnkruj/83GNh6EAqmYxpFVIroQlYtV139DCUkcrdXZQMlxGLpgJ3EA5XSgx+
	 M7PjZFOE9F8sviUiSKcukz5oZb9K38nHRt+NktFEjSlOvs+nir9QagM970871mEtSo5Dx
	 AiPKk30RWo5N243bn6Upiw/l/WTmnmZlGhvv3ZirgsK2Y8b7jsgXVbzv2ZmXsFEkS29TI
	 qv79cevpTaU88OtSIkaTrY9vY1kLjzjgdEREuPE7btxuJHMJwBW+p7254MoYdMJKtzvjq
	 xOmt2CPO0XhlTpVBVdy+2JEV6g12DPffgBD2/v+Dmpe1Ds4mft8pg/e7v/uY0QwNk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89B3606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89B3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjUch2528988
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:57:07 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498ey-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:57:07 -0800 (PST)
Received: from twshared83988.15.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:05 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id B5B8E2FCE29D0;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Weiming Shi <bestswngs@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Xiang
 Mei <xmei5@asu.edu>, <co+018500376d4b835e@bugs.sh>,
        <stable@vger.kernel.org>
In-Reply-To: <20261125160418.1518007-3-bestswngs@gmail.com>
References: <20261125160418.1518007-3-bestswngs@gmail.com>
Subject: Re: [PATCH] nvmet-tcp: reserve connect header digest and align
 PDUs
Message-ID: <179605421274.2842583.3103974109744726177.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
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
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd3 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=tMflFmxbIHpO58c918IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: say5JCB4IrH-dPYIAkVvf86yeC_jNYaW
X-Proofpoint-ORIG-GUID: say5JCB4IrH-dPYIAkVvf86yeC_jNYaW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXz5vENp2XcPRq
 AFgzwPbb/RYMiOU/WnB8ZKn+rwMTJkIrRH/17N4lIHehmVOGFq54SKObNPmYYO/EPlF5rmEQBsE
 cM1Us01VQgBsJ02gM5qwQIEjHeHgRBJjmwQ89ypk2hcEIsH8YY7rjAFZGHWZruVwSkfhmGAP2jK
 ZaStB9zOK8aJh4OKwORsRIECnd/d498k23Gp9/528B6+5hmW4tFpxCYp7yK/8So13MsqCLztIjp
 tAXoAZ5iT/Rsb3okr3FncoXtWozZMrcCZ2wPegLC/hvR2wsEKYU2bvFgs9xTJmg5g4XjC3cVZ5d
 FoXQPj/dDohHSZCtbJSONzP0V0WYQLDdD4cC6TtTnNWLz8eZliGrarQuUEV+dXRS8jcwPE6uh+T
 1LXUUEJvi5ZFAcX5zQhbcrpy+paSkesprsYwT7ZVpNEwGZp+p8LdyQWwLgWddGajv+3q/33fJCD
 r5TiZrYVuyZ6T+VBizQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX2d8CBcSjvc4F
 r63gn2OPioZjiVNQGRF//62k4Z3iM+9PzYtAiB0boDQ86nPTDp/W0DPC4urpBkjGM0edWukvlBG
 l8mgp30G6A+/T5EtHKVng+KK8GBR+Y0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01

On Wed, 25 Nov 2026 08:04:20 -0800, Weiming Shi wrote:
> With CONFIG_NVME_TARGET and CONFIG_NVME_TARGET_TCP enabled and a listening
> TCP target port configured by an administrator via configfs,
> nvmet_tcp_alloc_queue() calls nvmet_tcp_alloc_cmd(queue, &queue->connect)
> on accept before any socket read. At that point queue->hdr_digest is
> false and nvmet_tcp_hdgst_len() returns 0, so the response, data, and
> R2T PDU buffers on queue->connect are allocated at 24 bytes each.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet-tcp: reserve connect header digest and align PDUs
      commit: 04dcdfc5a636ae63f5674dc03703c2bf7b8b027d
--
Keith Busch <kbusch@kernel.org>

