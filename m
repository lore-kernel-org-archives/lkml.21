Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.208.135.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719096;
	b=GtXcwcHjSO5n1LnKlZIQpJnTj0neyYiRVXaxDZ11WFYON6YosFSETmK8JrrXgwJSroPq
	 YSELOiXwgQcWsFnudn+U5enhkHizbZV2DNea8ttn1/zzmJUQxwGpOluXgyk35gLros1BC
	 7K8Bf9zbCjN5iy1iLhUz3X6rH8u9s1C85Qais2/eX3GNHvJY6YXvtkwthUF2ldn5cNZkw
	 ko6+jestPqzQGhCh1fz7fYYonbLqH2n7twzbjgUKn0cI52nszgPKMSuz1NeFsVoXg8WmD
	 HiDdcxAPfcHW/TyKdTaEV9LL80+UHBPXTDEdZQLL1vltb/9zABk1vAK19Z2ouJKongA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RHlbNQjbab3bn7Kq1d+1hGjY8lpoxjMFNriz5eIvLH4=;
	b=UcZp8pFXlQW3mG8MgkKXhlb/Mrvz4esndHg9lkC1GZAlCfAJC0xGjdB4BMKrJxaIoTFv
	 SFiL83009WeHRmZ0YfFwuwQvobkPalPv6koUcWH0Sc07k69YlrJ6osonodeQLVfoflu0I
	 iwcPFLaA3m/Hz9rUaQFQCvV15ayOgA2Ef/eI1/lOGvP5Y7ov6KVafWT6qhatDlB1UoZcp
	 Rtj547MQhdpfxonWNVtksUqGLvtMUdHGy4SGkt2o0kSMm9RAMi9CnNkmvT8d/fQNYimFF
	 dECHWVTCpKrRKwDYyqDkXiP9BBzjqtAC/St8j4qhn5GNkjbM1j7rwKQ3tnxXnLRnjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuaishou.com;
	spf=pass smtp.mailfrom=kuaishou.com;
	dkim=pass header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=OiPHxfAj;
	arc=none smtp.remote-ip=203.208.135.72
Received: from bjy-spam.kuaishou.com (bjy-spam.kuaishou.com [203.208.135.72])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3617D606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3617D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=OiPHxfAj
Received: from xm-spam02.kuaishou.com (unknown [172.28.128.162])
	by bjy-spam.kuaishou.com (Postfix) with ESMTP id EDE8A2C000AC3;
	Tue, 08 Dec 2026 16:38:06 +0800 (CST)
Received: from bjm7-pm-mail11.kuaishou.com (unknown [172.28.1.93])
	by xm-spam02.kuaishou.com (Postfix) with ESMTPS id 4jkC5x4nV2z9vlvn;
	Tue,  8 Dec 2026 16:37:57 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; d=kuaishou.com; s=dkim; c=relaxed/relaxed;
	t=1796719077; h=from:subject:to:date:message-id;
	bh=RHlbNQjbab3bn7Kq1d+1hGjY8lpoxjMFNriz5eIvLH4=;
	b=OiPHxfAjteTWswGrHN2svThdPFUscjUje8DLhdfL6zptihkuKr2+bqjMEw+bivRkAQqy/WNP1D1
	kwS9raLdAeDwoWrBo42sQQwaam6N5gQ60xFmiQoI2JV8C5aCSJfutJaBZEFjm5jzTa57RQkD6Mq/U
	XO8sdiURyH6ch3wyr+c=
Received: from devbox (172.28.1.32) by bjm7-pm-mail11.kuaishou.com
 (172.28.1.93) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1118.20; Tue, 8 Dec
 2026 16:37:57 +0800
From: zhuyiming <zhuyiming@kuaishou.com>
To: <aainscow@uk.ibm.com>
CC: <ademaria@cloudflare.com>, <amarkuze@redhat.com>, <carges@cloudflare.com>,
	<ceph-devel@vger.kernel.org>, <idryomov@gmail.com>, <jlayton@kernel.org>,
	<linux-kernel@vger.kernel.org>, <mchangir@redhat.com>, <slava@dubeyko.com>,
	<stable@vger.kernel.org>, <xiubo.li@clyso.com>
Subject: Re: [PATCH 5/8] libceph: don't receive a reply that was revoked as it was handed over
Date: Tue, 8 Dec 2026 16:36:15 +0800
Message-ID: <20261208083615.2325217-1-zhuyiming@kuaishou.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: bjm7-pm-mail12.kuaishou.com (172.28.1.94) To
 bjm7-pm-mail11.kuaishou.com (172.28.1.93)

Hi Alex,

> +void ceph_msg_hand_over(struct ceph_msg *msg, struct ceph_connection *con)
> +{
> +	mutex_lock(&con->mutex);
> +	msg_con_set(msg, con);
> +	msg->handover = CEPH_MSG_HANDED_OVER;
> +	mutex_unlock(&con->mutex);
> +}

Storing the handover state on struct ceph_msg looks racy if an OSDMap
update moves the request from osdA to osdB and reuses the same
req->r_reply (m):

1. osdA's worker runs get_reply() -> ceph_msg_hand_over(m, conA),
   setting m->handover = CEPH_MSG_HANDED_OVER, drops osdA->lock and
   osdc->lock, and is preempted before ceph_con_in_msg_alloc()
   retakes conA->mutex.

2. An OSDMap update unlinks req from osdA and resends it to osdB.
   With patch 7, unlink_request() revokes m on conA and sets
   m->handover = CEPH_MSG_WITHDRAWN.  (With patch 5 alone, osdB's
   get_reply() sets WITHDRAWN when it revokes the previous receive.)

3. osdB receives a reply and its get_reply() reuses the same m,
   calling ceph_msg_hand_over(m, conB) under conB->mutex.  This
   overwrites m->handover from WITHDRAWN back to HANDED_OVER.  osdB
   can then enter ceph_con_in_msg_alloc(), clear m->handover = 0,
   and even complete the request so the caller frees the receive
   buffers.

4. osdA's worker finally retakes conA->mutex in
   ceph_con_in_msg_alloc():
   - m->handover is no longer CEPH_MSG_WITHDRAWN, so withdrawn is
     false and osdA installs m into conA->in_msg anyway (writing into
     buffers osdB is using or that the caller has already freed).
   - If osdB is still in its own handover window, osdA's unconditional
     m->handover = 0 also wipes osdB's HANDED_OVER flag.
   - Both allocators can also end up calling msg_con_set() under
     different con->mutex locks.

>  	mutex_unlock(&con->mutex);
>  	msg = con->ops->alloc_msg(con, hdr, skip);
>  	mutex_lock(&con->mutex);
> +	if (msg) {
> +		withdrawn = msg->handover == CEPH_MSG_WITHDRAWN;
> +		msg->handover = 0;
> +	}
>  	if (con->state != CEPH_CON_S_OPEN) {
>  		if (msg)
>  			ceph_msg_put(msg);
>  		return -EAGAIN;
>  	}

Because m->handover = 0 runs before checking con->state !=
CEPH_CON_S_OPEN, even if the map update closes conA (close_osd()) and
resends req to osdB, osdA waking up to return -EAGAIN will still clear
osdB's handover flag.

Could we track the pending handover and its withdrawal on struct
ceph_connection instead (e.g. a pending pointer + withdrawn flag,
cleared in ceph_con_reset_protocol())?  Then each connection only
touches its own state under its own con->mutex: when osdA sees
withdrawn or !OPEN, it simply drops its ref on m without rebinding or
installing it or affecting osdB, while still keeping the alloc_msg()
signature unchanged.

Thanks,
zhuyiming
