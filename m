Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034089;
	b=jBvQ6hMPpcBKdJ++XzZQMOqnAefYDlFzuPzvz0su+8eJzAJeUQN6v2RNwI4Vg+MZgSYV
	 mPMs8GiC99y/ksNA67wSjuIgAcmYV8esZbXLP/Z7a2/uymwLGKjY/gjFces4YAcnkPRYO
	 79jDJfVhjUI9QWka0FGW2dKaCHsUWlXCtQPFnK7Eq6D4bjer3cKFy4caOCyroA+lq4aHH
	 tjX0HN4S78wFVsK3nyUN8A+58AFM4LuHQSBOFzmfB04V3L3UE+U9/pw4VQ8Qfo8PJ36pr
	 iLU/cFAG/NzJBV0bZ+puZpB1b/jt6ntrh5rJX8PcipxoNM8XbXzfsErRzgimTfMxeIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
	b=SnqjUkkXrLwSaHtfg6EUnHLOg+FGGW85dg5pceeTLjZK0dV2KaHct2q8EuoWiTaSL64b
	 rhxKqXxEkEFPMaXTQrlQCy/YiHH65GKvAcstEbcOQdtFvc34qflmd0fzG2mHTje6SDbzk
	 rsGKwjNKwEAye2+wK48lhObMqzJ9AkQHHDRdpAqq9ixJV6nP6301gI/5I3a+ovPaDavV7
	 0jAnyZfYcTITglvQ7NMSX44DiUB9FkYpt3eI2bJ98Ionjof6AGvZcAkmGlEXwj4lWYnrf
	 XnjyllsU2pzQgkiUQDe9dkkDVjqRp7QZVgQM7TQ+Ip2tydpqjjkhFDuE7BNtP9KXXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpiBPlt0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLN1Uwry;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3FC606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpiBPlt0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLN1Uwry
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC03X4G2203657
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:08:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=; b=EpiBPlt0I4O7F0w4
	kIfeoVuPtRppKx5RWne04IaUP63Lf5DvAsjABhapOkn1hBmkQSNDqQk422BP0wY7
	HlioCrSikxv6BuwA1bjD6r6Kz+NnuNtlG0Jajg/g2nj9nVMnKTPgHKdYkUislSpO
	VRh84A/PESc5RrRaTgR+dvhIxyUIA1K7A1T+5mpoaT37EHDr695iVzpuI4YsEduv
	zV3buTxE3A57u49hQ0uOg3IKaX91lgb+GhIXGm6CVd3a9wQK8rJhTuHJaXde6m6K
	NsKBJ3OfuyjiTC5VTO+ttKHPpMEUac9wwwngNloPxMriMI6uK+v2A045+irss+Kt
	SZGezg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt93vk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:08:07 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so325658e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797034087; x=1797638887; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
        b=XLN1UwrywNjEEdnvS1cAzrz7olFOc6BYJ+5KybJdZz20krEUYMHobtwWGRaq6QKexi
         j9+n3TghKtHQffm5/O83hv6el+fC5UfFy7oM+idp40B6aHWxQy1AK3K8KertOpBCh5Bb
         TkI0I/As4oLjGPcETbA3CFTpubuMyKWHbxbBLbVWthW5tIgWWycvkAn02GY69MpkburS
         sDC1GqBtoq/lOYGWojc6qy6YCLkpws+gf5csGLqJIeG6b/pZHqQsy78GdswCXGvs9b7p
         FDsIihQtqb2815edqwlGpmcyD5FcyNy7BWSwdbkzMwhZZG5h/+140IlbeA6K2teR7Bro
         A+pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034087; x=1797638887;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
        b=h6Ets4im+9xZvf4A+PkQOtBke+fzeLDOMWHiofbz5pQWc2+M1X2w4Gz4QBi2DTmglO
         z8rFPC+H4Cl/Yn/EMW52uIfazMISHt1QzAHN+k/jYm9QhNOlWDLKKW8Okb6JT4KCsxlh
         CSurxr/TBobHW7kKCHevKiD5PwXwMeIKgWbBX4L+IZ1pTLJFsTi0kk7InmIwp+J7U4So
         DSPDHLk3HkbJ8yLQoy0v71IMC2BHNGzSMEJFk8AO44+zHvxKp9rdwepGKbTo4UNOADn4
         hmAG/oRG4ij6gxrzr/Y3hnscjJv3KGLMPkH9tHCJR4GFKfzpRETv5g1d+J89tgXtvRy9
         UCjA==
X-Forwarded-Encrypted: i=1; AL+hErFLrnKP9UwSuq2JhmQKfVRqSCfB9ApeGGMYbvZdHhJaYYVLydc82wmeS7xAtowlLsEHCo7ltljgYLWqc78=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLN5SrHW17NuHHLcLa1uEm/NqhDzeqZYMQ5xN8IgO0Uwd8WBXV
	ucyuGuuhDcD9Jn5s3bvw6hCRE9SmvV/2VtqGOlD+8R91A6L6Av6gqi70xeCahxQXRtxX3RJUIwr
	nDq4bSqk4ZJv8uqgqXBWBnt/B8kU8akaeUyx2KlhbWHuObHHhMv/7gmVD0eb/xufj+ZQ=
X-Gm-Gg: AZFdTZe9Wb3O5XRYwuEmFcD4LUdcOYS0svOlfKyx9hCEmttEIZtS4M8R2rPUyn6HXr7
	6zQ6W/kQdXI+MB2E+5i5GsHV5L5sJDtGgMiu106H26oBz5rvvgunQ/inuABgJayDmq8RDxvJ4oL
	l6yH8+FfZC8hc8dwJZrl0URqPWBrRP1EGE+nT69kKZa8oprIIv29SfpHi1r23fysr1kPpl8j+ZD
	V9hr/dt93at4N+YaRZ+xhllZHUgDWQ67wzwQVAiBm623+s+Wz/o1zXSU9cKC21eRu9vZ4cxppll
	xVZeyijwslPqbATJQp3gr7nyNh5XmFLozCbsHVBXwrq35EUI/mUKN07+dkWqf3JmLgGluo0+KpV
	Qi+n/9C+YJ3E8AsTOleTriMPv+LwsG4kB3fZzU8NsFji5gnpOVTN49/poZjyUAacrQNo+E8Z9Sm
	CbFpBF8xoN/hCjJ+XOatJJDgWN6zen75E/jn5fnm0Ak9/tbaLFAtP+QSwvwPUpSohuhfVo7EFql
	jcatyk=
X-Received: by 2002:a05:6102:3f48:b0:7b3:6079:1900 with SMTP id ada2fe7eead31-7db88eda17amr180959137.37.1797034086491;
        Fri, 11 Dec 2026 16:08:06 -0800 (PST)
X-Received: by 2002:a05:6102:3f48:b0:7b3:6079:1900 with SMTP id ada2fe7eead31-7db88eda17amr180932137.37.1797034085832;
        Fri, 11 Dec 2026 16:08:05 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm7583003f8f.8.2026.12.11.16.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:08:04 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:01 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH 4/6] misc: fastrpc: drop the DSP-response reference on
 channel removal
Message-ID: <axyQYbfWVx151vjy@tern>
References: <20261127104354.8452-1-srini@kernel.org>
 <20261127104354.8452-5-srini@kernel.org>
 <axxy2eHhgMi4rvXo@tern>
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
In-Reply-To: <axxy2eHhgMi4rvXo@tern>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX549ys1lQX+Mh
 XK1VUlujIUFGLmZD2eNzeFzKUcHtaEW/hIfVtdTRT/mz7WjH9DjOiijmVU2hvCQJwHLoI7FKZO2
 KRS9vcOk6x524TWIiq/luB6WM5xL6fI=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c9067 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pcS0oAfsE_kTHUiaPMwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: 0j6dSwX-Je5rVmOC0IcItKdqTQXzSksk
X-Proofpoint-ORIG-GUID: 0j6dSwX-Je5rVmOC0IcItKdqTQXzSksk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX7m8j4ROYb50o
 H7Ei/pSgvvxEzaaN6p8GfiswiTqRaHaaBfjc2OcxSM50oX+FeRga23OSYHb4mf6nFyfcVqjv0IA
 vEO2mbwIu3/ztW/j5pT/BrvIhu7FSL9DLQOEhTC024jK03o3/8pTezyHCMcoV/QLjzgUEPGV+WA
 2dalA8zwVp1kh6pE/e6f2Pv7YbL5huPxmWGshv68YzcqwGMIUvfrIDDuKm+17/wJCUc2LRUnaX0
 hbgBmWtCtN3t839sFkaK4r7Mb4m+EKGGcIVooEppVk+RlSBgnfqSXJ9T5ZkvOzn6cDmIpKIepix
 tMbbb+0BS/UeW6vWNfYt7ydiflyRctrMw3VOBWHxllb5n3B/muYhxIikaA95LifentyhC/cMPjV
 VLPXbNzZfGuBF7MUYUBdz0Wo2TgHK2IlkZCOVS0Q6M3o0sFxS7RLwC/x9zTud4OIOAT2H5I8DAy
 o3BPgv2S+oGU4Fw8W/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110095

On Fri, Dec 11, 2026 at 11:07:34PM +0100, Loïc Minier wrote:
> I don't know yet why the put makes the ADSP restart hit a NoC error.

It seems it was due to timing: fastrpc_rpmsg_remove() runs from
rproc_stop_subdevices(), before rproc->ops->stop() powers the DSP off.
In my test, a recovery started from remoteproc debugfs "crash", the
ADSP is still running at that point, as it would be for an orderly
stop. With this patch, the put it schedules frees the in-flight
contexts, and unmaps their maps and buffers, while the ADSP can still
access them. Before this patch they leaked and stayed mapped, which is
why dropping the put avoided the NoC error.

kprobe trace of one recovery, on v7.4-rc6 with 7b982a5e39b1,
81b3908cf7b9, 112dc91edd51, 85f055e32e9f, 367972113065, e8ac43ce9e5e,
this patch and Shawn's "misc: fastrpc: Keep compute-cb devices across
channel removal" [1] (ftrace timestamps, in seconds):

  59.639268  fastrpc_rpmsg_remove()
  59.639476  qcom_scm_assign_mem(addr=0xff400000, size=0x800000), remote heap back to HLOS
  59.639496  fastrpc_context_free() x3, fastrpc_free_map() x3, until 59.657995
  59.886331  qcom_pas_stop()
  59.938402  qcom_scm_pas_shutdown() returns 0
  59.941822  remoteproc remoteproc1: stopped remote processor adsp

So the contexts are freed 250-300 ms before the ADSP is shut down.

Deferring the put until QCOM_SSR_AFTER_SHUTDOWN, which
rproc_unprepare_subdevices() sends after ops->stop(), keeps the leak
fix and avoids the failure. On the same stack, with the diff below:

  without the diff:  0/2 boots pass, ADSP offline after a NoC error
  with the diff:     8/8 boots pass, 80/80 recoveries, no NoC error

and every recovery released 2 to 5 deferred contexts. The trace now
reads:

  60.010922  fastrpc_rpmsg_remove()
  60.011681  qcom_scm_assign_mem(addr=0xff400000, size=0x800000)
  60.199033  qcom_pas_stop()
  60.249821  qcom_scm_pas_shutdown() returns 0
  60.251474  QCOM_SSR_AFTER_SHUTDOWN
  60.251509  fastrpc_context_free() x3, fastrpc_free_map() x3
  60.253206  remoteproc remoteproc1: stopped remote processor adsp

The diff is only to support this explanation, not for merging: contexts
stay deferred if the channel goes away without an SSR (e.g. driver
unbind), it doesn't address the race sashiko-bot reported on v4 [2], and
it's based on the stack above, so it predates "misc: fastrpc: make
put_work scheduling lock-free" and doesn't cover the interrupted list
that 28b1f55cba43 added. I hope it helps with reworking this patch
rather than reverting it.

The remote heap is handed back to HLOS by fastrpc_rpmsg_remove() at
the same early point, which looks like the same ordering problem,
although it didn't cause failures in my runs.

Shawn, this also fits why your patch fixes the resets on v7.4-rc6:
there, fastrpc_rpmsg_remove() destroys the compute-cb devices, and
with them their IOMMU domains, at that same point.

[1] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/sashiko-outbox-218551@kernel.org/

Thanks,
- Loïc

---
diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b4b5b3d56bfe..da45272cb21d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -28,6 +28,7 @@
 #include <linux/bitops.h>
 #include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/remoteproc/qcom_rproc.h>
 
 #define ADSP_DOMAIN_ID (0)
 #define MDSP_DOMAIN_ID (1)
@@ -281,6 +282,8 @@ struct fastrpc_invoke_ctx {
 	struct list_head node; /* list of ctxs */
 	struct completion work;
 	struct work_struct put_work;
+	/* on fastrpc_ssr[].ctxs while its put waits for the DSP to stop */
+	struct list_head deferred_node;
 	struct fastrpc_msg msg;
 	struct fastrpc_user *fl;
 	union fastrpc_remote_arg *rpra;
@@ -737,6 +740,7 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 	ctx->cctx = cctx;
 	init_completion(&ctx->work);
 	INIT_WORK(&ctx->put_work, fastrpc_context_put_wq);
+	INIT_LIST_HEAD(&ctx->deferred_node);
 
 	spin_lock(&user->lock);
 	list_add_tail(&ctx->node, &user->pending);
@@ -2582,6 +2586,105 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				  cctx->vmperms, cctx->vmcount);
 }
 
+/*
+ * Per-domain SSR notifier. fastrpc_rpmsg_remove() runs from
+ * rproc_stop_subdevices(), before the remote processor is powered off, so
+ * the DSP may still be using the buffers and maps of the contexts that were
+ * in flight. Defer the put that frees them until QCOM_SSR_AFTER_SHUTDOWN.
+ */
+#define FASTRPC_SSR_DOMAINS	(GDSP_DOMAIN_ID + 1)
+
+static struct fastrpc_ssr {
+	struct notifier_block nb;
+	void *handle;
+	spinlock_t lock;
+	struct list_head ctxs;
+} fastrpc_ssr[FASTRPC_SSR_DOMAINS];
+static DEFINE_MUTEX(fastrpc_ssr_mutex);
+
+static const char *fastrpc_ssr_name(int domain_id)
+{
+	switch (domain_id) {
+	case ADSP_DOMAIN_ID:
+		return "lpass";
+	case CDSP_DOMAIN_ID:
+		return "cdsp";
+	case MDSP_DOMAIN_ID:
+		return "mpss";
+	case SDSP_DOMAIN_ID:
+		return "dsps";
+	default:
+		return NULL;
+	}
+}
+
+static int fastrpc_ssr_notify(struct notifier_block *nb, unsigned long event,
+			      void *data)
+{
+	struct fastrpc_ssr *ssr = container_of(nb, struct fastrpc_ssr, nb);
+	struct qcom_ssr_notify_data *notify = data;
+	struct fastrpc_invoke_ctx *ctx, *n;
+	unsigned long flags;
+	LIST_HEAD(ctxs);
+	int count = 0;
+
+	if (event != QCOM_SSR_AFTER_SHUTDOWN)
+		return NOTIFY_DONE;
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_splice_init(&ssr->ctxs, &ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+
+	list_for_each_entry_safe(ctx, n, &ctxs, deferred_node) {
+		list_del_init(&ctx->deferred_node);
+		schedule_work(&ctx->put_work);
+		count++;
+	}
+	pr_info("fastrpc: %s shut down, released %d deferred contexts\n",
+		notify->name, count);
+
+	return NOTIFY_OK;
+}
+
+static void fastrpc_ssr_register(int domain_id)
+{
+	struct fastrpc_ssr *ssr = &fastrpc_ssr[domain_id];
+	const char *name = fastrpc_ssr_name(domain_id);
+	void *handle;
+
+	if (!name)
+		return;
+
+	mutex_lock(&fastrpc_ssr_mutex);
+	if (!ssr->handle) {
+		ssr->nb.notifier_call = fastrpc_ssr_notify;
+		handle = qcom_register_ssr_notifier(name, &ssr->nb);
+		if (IS_ERR(handle))
+			pr_warn("fastrpc: no SSR notifier for %s: %ld\n", name,
+				PTR_ERR(handle));
+		else
+			ssr->handle = handle;
+	}
+	mutex_unlock(&fastrpc_ssr_mutex);
+}
+
+/* Drop the DSP-response reference of @ctx once its DSP has stopped */
+static void fastrpc_context_put_after_shutdown(struct fastrpc_channel_ctx *cctx,
+					       struct fastrpc_invoke_ctx *ctx)
+{
+	struct fastrpc_ssr *ssr = &fastrpc_ssr[cctx->domain_id];
+	unsigned long flags;
+
+	if (!ssr->handle) {
+		schedule_work(&ctx->put_work);
+		return;
+	}
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_add_tail(&ctx->deferred_node, &ssr->ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+}
+
 static void fastrpc_notify_users(struct fastrpc_user *user)
 {
 	struct fastrpc_invoke_ctx *ctx;
@@ -2594,9 +2697,10 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 		 * fastrpc_invoke_send() took a second reference for the
 		 * DSP response that will now never arrive since the
 		 * channel is gone; schedule the matching put the same
-		 * way a real response would via fastrpc_rpmsg_callback().
+		 * way a real response would via fastrpc_rpmsg_callback(),
+		 * but only once the DSP has stopped.
 		 */
-		schedule_work(&ctx->put_work);
+		fastrpc_context_put_after_shutdown(user->cctx, ctx);
 	}
 	spin_unlock(&user->lock);
 }
@@ -2670,6 +2774,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
+	fastrpc_ssr_register(domain_id);
 	data->rpdev = rpdev;
 	dev_set_drvdata(&rpdev->dev, data);
 
@@ -2881,13 +2986,26 @@ static struct rpmsg_driver fastrpc_driver = {
 
 static int __init fastrpc_init(void)
 {
+	int i;
+
+	for (i = 0; i < FASTRPC_SSR_DOMAINS; i++) {
+		spin_lock_init(&fastrpc_ssr[i].lock);
+		INIT_LIST_HEAD(&fastrpc_ssr[i].ctxs);
+	}
+
 	return register_rpmsg_driver(&fastrpc_driver);
 }
 module_init(fastrpc_init);
 
 static void __exit fastrpc_exit(void)
 {
+	int i;
+
 	unregister_rpmsg_driver(&fastrpc_driver);
+	for (i = 0; i < FASTRPC_SSR_DOMAINS; i++)
+		if (fastrpc_ssr[i].handle)
+			qcom_unregister_ssr_notifier(fastrpc_ssr[i].handle,
+						     &fastrpc_ssr[i].nb);
 	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
 	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
 }
