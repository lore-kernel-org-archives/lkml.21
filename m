Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798761974;
	b=yYt3ycRYyVLEz5Q9hUUXO1yQ3idqHg8p/T6VNPfIPz//w7r99Yy6R5Dhs0SWTMA9DEHK
	 ocXoUkUFtMQIgoXW5/16WKbzNKjw+oHlrc/PptjGMR3wSzjTVXI2vCWCt7RR0DGxYstmr
	 6P7OFp+0hpq+uxbcf4lCd87DzRtTq3eN/Z+zfBTj27paO1eFXqvd2rBHUXJkX1NfSXGLX
	 8RXgzBx5TWSObZXPzL+HTNPymI2Dsuw7r++fGfbUikxCIJhosbrG7oHzpkRTAVP7uae0Z
	 SuQ/J33YubXq8qMsL5fi+2Vx2QSpASVkelYolFUr5KlA1ReZnV5aeWyc7/tHLlJjUgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761974;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=D7LmvkdSL369ko+aZ+b9gUOLCHcOHCRKKpbIuLUE9nA=;
	b=bo5i7glB5HEOPA8dZHUKPpZXpNfOasGBrXqhhnWhj7HEtOVkM1W9t54hq1g6wnapiium
	 c86NoNO638FdFEP3wPH5WTmNW0V14TiUlQuVnZ56HWyNdT8k9xgzizSWwBQIG6g1fZAF7
	 BpbzSnRNeQeDVpE6J7+jOFtriroJc6wd0fsBF7G8Cr2MeowmiTJDu+j7AknBxOG2qiQ+d
	 driICfrTZ7T0oBJm+atEiw4oZ/6+P1hfK/KTQrd3OjNmYzS3Dgrwbw575d6Sy6MCb3jd+
	 x5s26oLcGQhuonaF/QN3mx+kzDTddYg1w9lUwmOg5rB2Nhze6PFzLVpCuZiUAMXe1rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=cFjqSrRq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011025.outbound.protection.outlook.com [52.103.39.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FE6606A6A4
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FE6606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=cFjqSrRq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dx01wr/rqtqk5EEq+qkmjoaVkje+kBEnFoICswZGjiFjUwp0s396pXRNe8vQZ6Di4W8damikCSjEVhvlPKbxqMh5+v6US86+W88KRSdLYJqIfCPv4Di3LJ5bhQYnYmu0secO2g3ZhaE9CJbLx6AZR6BL+fqxo3Lhpmrsw7va67vG3nAh8CwBBy5cVhTlznpyjbSMPLNcF7vV7X4N9qenTsAGfffx9T2TrX39diZb8rhXbxkWuKSJBrWXy/qQRtvjl7lak+7WohSendOCj2YoNGkO0MyVD2aqUPlf1b4uoQTu1DspCzjZUUmWcFGX63HoXdZsBIeA6otXvNMd7MlQFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D7LmvkdSL369ko+aZ+b9gUOLCHcOHCRKKpbIuLUE9nA=;
 b=M/CQ2ATR4uZ7KU5sh9O0rQZd+2Q+r4adDpBDX6T1/IQcGEpRIqDHiJ/RVqL45Pzr8VTCO35aMm1BiUlsQMVTRca0uoKoeMjf+MkWa3J3a1NFa4zdzqD9s+y1LpW0Mjz6uA3vPwsTNj4BkPSInQSWV7INaWx2QHfTaahUKuDLMpJrKlnZlHQVr+QfvKQDmlcgQRRLgiBt0mFjFKAMe6cFZ2Kd7UIa++kGMbdAKziNp2y7DY6t9pfXZRZg4nJ4yfxiKm0sppGjSUDxDxxurtYxosdgD9JjtmX1ELOYjLumhpLR5KfB9LJNo1sSWt+b+wq04QumJZEk/v8+c4EKDjRt0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D7LmvkdSL369ko+aZ+b9gUOLCHcOHCRKKpbIuLUE9nA=;
 b=cFjqSrRqx/hbSySPSPkGXq8tGG+qjSHmYkRsIRzkPdZB9f/42YBFgKEcOV0ZIr+tvFTIlUcoF7TYX/3CAlPkDrzkpL1CrY2fD+4w34VCjSrXkNb4Vn2bNGunGlcI1O7pSn+REcITqHNDag6dKPinu71X9SKG6kirT7bDTzhjbTbRy6fPT/ozk2O4zM2McwoDTouVbVOB0SXSTcuxGL42cFYea8TjhzhCMSZICIRBHzGrZLl4ZNvgsEkQhU/aNWNDMsV0z00c2T2ZtOeTcjeHjodgecbzJs60FM+YFCKUGhlG16WZhnNZrImQyvQ1vGVvHSbvhnT71sPefH8da5WfDA==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by BESP191MB121563.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan
 2027 00:06:10 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Fri, 1 Jan 2027
 00:06:10 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Keith Busch <kbusch@kernel.org>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi
 Grimberg <sagi@grimberg.me>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()
Thread-Topic: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()
Thread-Index: AQHdmYPnkhUJI3YLB0KdHT+zI5u5wQ==
Date: Fri, 1 Jan 2027 00:06:10 +0000
Message-ID: <1798761898047.2181.569348755713739725@petv11.hotmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|BESP191MB121563:EE_
x-ms-publictraffictype: Email
client-request-id: 1a297c18-c2f4-4190-80a5-503224fa7e41
request-id: 65d82a3f-7b52-4b55-463b-08df679b0a68
x-ms-office365-filtering-correlation-id: 65d82a3f-7b52-4b55-463b-08df679b0a68
x-microsoft-antispam:
 BCL:0;ARA:14566002|16041099003|12121999013|38102599003|41001999006|22091999003|4040399003|21061999006|5062599005|24121999003|31061999003|19110799012|261223233016899003|8062599012|8060799015|24021099003|4140399003|15080799012|25031999004|26121999007|440099028|4302099013|3412199025|26104999009|10035399007|102099032|1602099012|12091999003|40105399003|53005399003|3430499035;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?5+JKOAxE+40DEWGRfLrLafgqLIjwZFPCsPNulOQvB/OGzuIPk0DySa3XunWh?=
 =?us-ascii?Q?G5QZmqSGQVyB1JDdQ54xjJuupGepxXE4DmoWM2q2BjogHyHPT8735yJp9JoK?=
 =?us-ascii?Q?BEGEC4chWHdCDX8YwX2jVS/X5V9+xyZ3mc+nZoMDzzHMokNrNMAmRcrSWrDK?=
 =?us-ascii?Q?FgSDQ2mg7iIytcf3wGtkBfwFL97SgfedKEPA+OHrxbChhh4LSQtahxAQeDkI?=
 =?us-ascii?Q?c6q91HAk3Ag5MZVrOvvjHbtvnLYyUVypH9cyTz279qDcjyAoOQhMWjLJvD4T?=
 =?us-ascii?Q?HpPPijYhnC/wFUplqv0/o67v81KBKXACeKlqS5T/WaDexMhEU5PLUYV/qluS?=
 =?us-ascii?Q?ILeQ6zc6y2WpJDrjyucieyZDC+X250JkqV2ochLEjm+dEvFpjb3kSaHOHeq7?=
 =?us-ascii?Q?3/EH8Eo0WfF5JI2dkbBy9j9f7v/b03phXi333zOD8+mxlvaapGqgQVz9OVtU?=
 =?us-ascii?Q?2m5W4QbBi2d83SGHKgwiFoQg1LxdM616dds66GK/xfdwFi9l3hIaai7Cd9dj?=
 =?us-ascii?Q?CoZWcyK3iyX/jds95ltUO/kmjdFy+ZFy468sXp98msS/szjPujE7tuuP+QR6?=
 =?us-ascii?Q?aXfQXJc5BbmOzrz4faN6MZvJyikd7XMq2dJxI3n+S1g8TIv5IgkLS3oCmm6J?=
 =?us-ascii?Q?19n/XdQEkeKTLyJKJVu0DnetRp2hvRjdYwohnlehrrhxuwjvs0XW4vCRE/zD?=
 =?us-ascii?Q?ja4GA2svSy8qI9u4RhPYQ3Mg8aUUuB3E1hDUfQ0dm0dZCxKck84ZGGSZtBfu?=
 =?us-ascii?Q?3iqTpgVpTkoG824kSjQs/3qbcAeD9pU9XW9nyQGhPLUQjh3WNRaydwruja3r?=
 =?us-ascii?Q?GeYG+l61MZi8X/4lXbbDcJV1bce9o8p3m0y6Z6rptNZoFZgIQINZQO3a2bfw?=
 =?us-ascii?Q?NVnGm8J23s+G/nP71Fts8MBwj7YyWo4oYeJEz1pRQV/VcA4Ocdw1bvh0LV8D?=
 =?us-ascii?Q?p0VwQZpUGabdyfp3iRf1Vg9XJisIya5gfKAvVgyJNBxB1kMxGfTTYgjOhDNq?=
 =?us-ascii?Q?lUV3J1q3ycC3uFTuCsOC2SU5dd01Sbw1Msu5OXnSnz9Pwh0Zzt3rbUl3K8jX?=
 =?us-ascii?Q?7IRZdpjprMJH7pHiqeoJ4n2rBkpWezBcAR/P+59cdp1dQZ93d95bnSAhieud?=
 =?us-ascii?Q?9zpmAIUCQ8EqjCY7SAh225F2jYCgzQ2K4SZggnyr2Rh+LWHFsz1AVZ38Ulmu?=
 =?us-ascii?Q?J0yXCMR7iFqLcyhmR28v8yGku7PVrBJMwv0O2FA1PG9Jfu61XZPilQ3qs8At?=
 =?us-ascii?Q?JlfFLaC4gsC1Md7fYT5bKlDvN2iZkYVwtBPQiPqu6125vtMapwzUpklT0KQV?=
 =?us-ascii?Q?ZExKBoZWM6lBP6XTExuMxNYk?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?rjYmqfCczCIdBCcpOAE1HynQuju5LKFvPjxNQl5MVtbwB9XUHzu4M3b7tUli?=
 =?us-ascii?Q?TNsRs9z1aDpOkAjYD15eqgleGnTQw3OjbrlUFIIl6Fph6W0dEvjI4YhirC6X?=
 =?us-ascii?Q?mKPEZp8vPl8NIwRjnosr+UxmFfVh13ljnwsusPoJr3FtqczDOA/u/efTeMKu?=
 =?us-ascii?Q?gWZbImXP0Rtw7lE3Vw4bQ/wEdtB4ORHWFolDPhP4RnqLF1hGnKuATxXF2URc?=
 =?us-ascii?Q?7A26RbM99wrulY7wBN+fhp7QuchR/pzxsOKmCDHXVxLXnukvna24+A8B8Xxv?=
 =?us-ascii?Q?p9tfxlELMMtkrl08ujFG3X/5/oUuUVv4G74Nn5dtw0KGTPcUKTwCEbJTl4CM?=
 =?us-ascii?Q?iyFUoixht3JU+L9Kq1SUv3Dy2+jtO6WDr/5syaM4YXMM2IaZ4sh+j+RcHx5p?=
 =?us-ascii?Q?Kx2dlv2gYCsvv4xirNUwB/FlMYzi2llPpjZXQZknKDFJyEMYP42H1tdTc+Wf?=
 =?us-ascii?Q?viyyirCXv8lop1K5oppcbosr1ANeEid9Xp2442ElF/1T1fb5E/lFFTy8tRE5?=
 =?us-ascii?Q?vzQGY4hWsIuZ1k7KNnr9cFdlujMdGyQZruRMgqP45r4bnj+E6vHEjI8KM7sI?=
 =?us-ascii?Q?U54dfJhfJmXVna7QkpIajU/h7jplIRUV4F37DM+GFdUHV/uVWnLT0Crfd9+J?=
 =?us-ascii?Q?3z2grPjDVXvWHL2xN9s8FFvighPUWjAQuLZHHTbsA0MFjWglfLl9wsfYFidI?=
 =?us-ascii?Q?To7bW3nph0OF4+YBxqnnYumQ/BW5a9befjapwEQGhAHDXxn6AIfPGHhtmPRO?=
 =?us-ascii?Q?mqI0/ovvrlIxyufdBW7wGBBVW6627UqG9+3B5pnuvhKG8D41rYpFrsBqeqOZ?=
 =?us-ascii?Q?nR1QzJ19IJHq8DF9aIM+/+keaZD9L0ORWlURi2J+c/PD04ZOjNmsv3DvtjG4?=
 =?us-ascii?Q?eELA+G0xZT65mS4Co0PbsoQlXEETG6HEwdpX0imECQsULkyagWCIyti0OOJr?=
 =?us-ascii?Q?Lelbuk237FNFZVKR47btUWRisSkB8z6Xas00FjEAEItIe1709gb8NbNnhD7c?=
 =?us-ascii?Q?wopFNIRrRgUBLPj8a8PCoScJiOwvXA+pNzPocnbDTxk5VGCNwcBpUrfan/cx?=
 =?us-ascii?Q?RFzzonUUS/qfDRcISYjHN1TwSDI/io1RrPO04i9GMXPnHhWme+lTkiSVnpex?=
 =?us-ascii?Q?XrfnAONnOsm6/wv7QbLvCI/YbMFLSlgBcjoIY/n1tQF3yn4/WgrO6pDgx/7m?=
 =?us-ascii?Q?3UxJeSOOjDMl3J3z65OvbTTeRE2ki6e1N2eY1TT66d3rRTxcMOyY2iC+Lziy?=
 =?us-ascii?Q?tBGNSRxi9nHAt8u4yuj8ZrrgKwPAiDKxzSrNHUej7t+uR6HxrZ+ekYwuouDQ?=
 =?us-ascii?Q?+Qxo8LDuNeZrzDYsSAp7ImTCiSBxPnzDbci+doVVCYBz5vT8PLNTsunuJNL6?=
 =?us-ascii?Q?04XF4LM=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <56C9C6E87330184D9CAE677DE7A6BFA9@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 65d82a3f-7b52-4b55-463b-08df679b0a68
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 00:06:10.1802
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP191MB121563

Hi Keith, Jens, Christoph, Sagi,

syzbot's report for the NULL dereference in the nvme_sq tracepoint is still
open. nvme_req_qid() checks req->q->queuedata before using it, then
dereferences req->mq_hctx without checking, and __blk_mq_free_request()
clears that. During a reset the tracepoint runs on a request that has
already been through there, and the fault lands on offset 0x218 of NULL,
which is where queue_num sits.

The patch adds the missing check next to the existing one. It builds for
powerpc64le with CONFIG_BLK_DEV_NVME and checkpatch is clean, but I have no=
t
tested it against a controller that is actually resetting.

Thanks,
Mahmoud

From c10d8461b87f964abb6921288549865fbe37cc82 Mon Sep 17 00:00:00 2001
From: Mahmoud Ahmed <petv11@hotmail.com>
Date: Fri, 1 Jan 2027 02:04:10 +0200
Subject: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()

syzbot reports a NULL pointer dereference from the nvme_sq tracepoint,
with tracing enabled:

  nvme nvme0: Disabling device after reset failure: -19
  KASAN: null-ptr-deref in range [0x0000000000000218-0x000000000000021f]
  Workqueue: nvme-reset-wq nvme_reset_work
  pc : nvme_req_qid
  pc : trace_event_raw_event_nvme_sq

nvme_req_qid() already guards against a request whose queue has no
queuedata, but it then dereferences req->mq_hctx, which
__blk_mq_free_request() clears. During a reset the tracepoint can run on a
request that has already been through there.

Check both, the same way.

Reported-by: syzbot+3b1e06f40c5c8709a288@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D3b1e06f40c5c8709a288
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>
---
 drivers/nvme/host/nvme.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 18c8c3cbf..3e06ba0f1 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -301,7 +301,7 @@ static inline struct nvme_request *nvme_req(struct requ=
est *req)
=20
 static inline u16 nvme_req_qid(struct request *req)
 {
-	if (!req->q->queuedata)
+	if (!req->q->queuedata || !req->mq_hctx)
 		return 0;
=20
 	return req->mq_hctx->queue_num + 1;
--=20
2.34.1
