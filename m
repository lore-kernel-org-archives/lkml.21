Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054235;
	b=vi+JrWW+YaOKn3t4sNZnTsQqUuGspD0hRIcO6CypXQiLcWAY0MjA2Vz6J03z48NDMJml
	 s3okoHU+Ux3YCoIydgjEg/YZpOAzFwy/KDQc+Qh3TUPaVO8mbgXMgZBdIMhqoQbFHGO7S
	 ms8dGFSk1r/xwqusZpz3Nps/q+muDhpmOWhbWrLOFctKiKjLGrU4312q1nXmn8//6B8gN
	 aHutJhCd7Dd/a7EmdQd20hqjZa3pHCrM5oKmHikWtpGLrmkgptSNttl27e/a9ZQReaxd6
	 z7o4mwuv3FILluWqIO9r+OdzxGJoOo+3gwwqxqVdp6ZHhsdNYvlUyPV3CSqALKbJyFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054235;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=NWOWuVnCkM2nxM8CBJmGOB99MB2SgiR406IQlT8TEtw=;
	b=SA+p0m8lMugk3TE9vBOtS9nOruC3/Bd596meNOAko378MEjVNWKTVbB96VU2bXzSkKs4
	 ZX2MiuAm0POSSE3/Pizr/YXxL9mjNUiZFz/4rcHSbCRtdgd6Hlo/PULgHjXdNjpGnVhQ4
	 MgV+4/oBoQeyzrJzxOhndDljCa8H1+R/Z3CYCDrap5Ab915oa7QVz5on70FCDSwzCnu1H
	 aPGaaG/zdBcCf6h1hyEgIm2jyLFqG0PqmugCWMRElI+6Mq2AVMnx7sLW3ImyEqYEMTBYm
	 u+r6YYh/kOooZf3AT7iBVBMIY1rVVeGEeynFwmOeA/SFDUTC+j/0BaWhwJS85MvI+Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768F0606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjX9F696256
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:57:14 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wjhhrqh-19
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:57:14 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:09 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id C397B2FCE29D2;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Seiji Nishikawa <snishika@redhat.com>
CC: Hannes Reinecke <hare@suse.de>, Chris Leech <cleech@redhat.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261126085653.3339227-1-snishika@redhat.com>
References: <20261126085653.3339227-1-snishika@redhat.com>
Subject: Re: [PATCH] nvme-tcp: fix use of a released socket in
 nvme_tcp_poll()
Message-ID: <179605421279.2842583.2818877266317621905.b4-ty@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX3F4Rb9sD2NBj
 jf0Uqzc+NmbgqyGqMjBp7tXdeuavtEUtotiRzusYDAFCEB67cq03IU5J1TboZmI+KuOT/N0GKFK
 jBvS/MQ+6qnAZdHRNRp4qilkqCGUcjc=
X-Proofpoint-GUID: NSurWGX-mkcJ_EtOMqZ_pSRz6j3Xp-cJ
X-Proofpoint-ORIG-GUID: NSurWGX-mkcJ_EtOMqZ_pSRz6j3Xp-cJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX1HDCj8kQr7Hj
 Zaw/dHCWKKNNrJA2XWgxxed+pEbmVCU3N+TJSE/13yOs1BJHWnEUSocfrIg8cCBRf8nbncoTw30
 fiOlXuHtnM5/rjqHH406cFChbPSIujQarzS3xmKNBwxjR/iwGCIpn2bDn9Qf39Dvor4lkNr6lJL
 FGyJhLHTXjSZYy3nvLP0avDTgt8+PbI6yc5p3+4tAN+QoeaPqQF+7QGMYhrGh9tIA/eZ6xNPvwD
 +8f1lSMfAOED5NF78VA8/4PUxrYE3ZskyPfpFm2Qe88tDVJ5RFnff0njKmO700fw2cQiiPLoiuS
 wwg75nflhd9us4XMKCPpWye4oDD6sI7bUUjqCJnHQ4fhwkZ1GW1ORMqOINcJsMoq9tsdDGX43ql
 u+R5jDB+EqkYwKHpM11I4y39Y09yFTHzdbiFlCxFfVjUn8onZuUI4poYHrZRwbk0FpMH6ZMOjed
 SZVOpYnfo5m8PY90aOQ==
X-Authority-Analysis: v=2.4 cv=Kv7YSmWN c=1 sm=1 tr=0 ts=6b0d9cda cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=tslUfFTmkTDvcz0DdHcA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01

On Thu, 26 Nov 2026 17:56:53 +0900, Seiji Nishikawa wrote:
> A controller reset while polled I/O is running crashes the kernel:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000018
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
>   Oops: Oops: 0000 [#1] SMP PTI
>   CPU: 2 UID: 0 PID: 2585 Comm: fio
>   RIP: 0010:nvme_tcp_poll+0x14/0xd0 [nvme_tcp]
>   Call Trace:
>    <TASK>
>    blk_mq_poll+0x6e/0xc0
>    bio_poll+0x8e/0x140
>    iocb_bio_iopoll+0x2e/0x50
>    io_do_iopoll+0xda/0x470
>    __se_sys_io_uring_enter+0x43f/0x7a0
>    do_syscall_64+0xe9/0x340
>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-tcp: fix use of a released socket in nvme_tcp_poll()
      commit: dec3191a73935e2ed7eadffaa0bd3b723a7122a8
--
Keith Busch <kbusch@kernel.org>

