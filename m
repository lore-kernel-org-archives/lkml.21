Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799942;
	b=2fjPnljAY3tAVU70a5TStjIzLF9wrX3owSPfj6s6XNMA95E/3nBnSAK1L9kU8U62/DTB
	 M8GLfKS8HuTGT3Bqy8MKIJ0lT6kt386vgkGzJ47zn6NSFnAVEuJ1rGs+afZkzELqQgUh5
	 jv9xdCbuvlPRycSdwdxNZrWBniXNehUKzV7PMv9CtDPZut8rfIVDaKVBpo08bye0yj8Zn
	 LJAoaB3NeBsD8OMlIJ+hBmq1ZGBLB6JA0jBZiyML+QPv1Cc+3qKb8im1MKHFkV2N+YfLX
	 abcU64d6JrKFgjoXP3GF1yBfR41OmQ7ZYZVURqoa52ohVpE+5cnbSJHlQVAlH/CnxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799942;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UXf4g7ZL7UPlTQ/+l80tXTKDdsC6YkRiRd2oe1C8wyk=;
	b=tvBXzACUp2ImZVV8E0AT+SHYgnzSqIC5pnqcOkuB5ADm4TlPcs7lwdkyFdJYtGkT2SF+
	 JcCCLea4HbZU0+fjF9VBWvnQklLhdlu0xfggxm51gy1bc+5LuZg+XuALwkEagXqGRDvLA
	 iDIv4o7mkoqA/NmpDPyZ7vfq4CEYsvX18FZ9W5D05Pmetsekm1jbkJ93/qn0Kzg9eRMfP
	 ig8NTGefJGLCnawXODL54/Q4m3a4gpJha0fV1VI91CognpAzfdPKLLt1fmhMQrCJjx1TM
	 vpuk04frb/xwjtVhsWsLSEPsZUjaM55jAMK3hccIKyRFkVvnHx8NMejxpPrTKWO9RtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=IBJEkCbX;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=AIZxGySg;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B3A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=IBJEkCbX;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=AIZxGySg
DKIM2-Signature: i=1; m=1; t=1796799941; d=talkjune.com; mf=PGIxYXVqNGZw
	dHpwYjJrcHlvd2N2aWd2ZHJtZTU1Z3hhaXdkeWNjcGp6b2I3bGd1NDZqdGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:PHqHJ2OLUyDH4nHOEvOcjkH8Iy94cwWBIS4d3RXF9u156hSRgz6T
	MdDG8T9XLV2ipOgDkrWK3Sxh96FbISIP9BeobYJ8ZGG26SYgBwbAe+Fvv73PXaa8louStruR
	Z2yxiDIWIItYk7rHiQPu4amNCAZubKorqqT/C+UKcsFH6iA2izg0tDgCZycdFcEJ/XVLkzrU
	GhKtmu3fmRdbOleUonlQtxPxAywdO0DLOfTrPkdkl42ZTKuRrE1t9ojsFP9pQJfHNc1hmtXe
	xXNTYqZ9szUlA9nunymkz1H6y64yAOAXFjQmYQms/+Mc+mRsfBec5NRTZYcHmfOADJMCY1/3
	kg==;
Message-Instance: m=1; h=sha256:5bHURWx9hUF2raKPN0MkyK+a/qOUQ6dKgBYc/OEL
	x6c=:5yMoUn/oEJePhsO2RBIqyr6wK+SRzWv4flqRtoLKjvM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796799941; x=1797404741; bh=
	UXf4g7ZL7UPlTQ/+l80tXTKDdsC6YkRiRd2oe1C8wyk=; b=IBJEkCbXzHi06wceOooPPXQumem
	4/w0Yk5DH/+vp9Wjik6d5WyDnaCdcvNaiQYeqdO+ddyHxJ8uh5ECEf+QoUA1FPQKL1KGiTe9yBv
	tlc6PIH+Rut7f9Nesm/YCDC4oNXca0LVRTa6lGikBtFt9krCi15I3mzWtRV2SjcG4086k6VgxDH
	NlUhtHPhslkZK8hkRKuQSZQkCjTvReloZq9MtCF3Z/sDYfAbRcPypDOyCBUns7ps2Mwi3Ga1HQ5
	bj53x5UnjGTuL7XZwIlqJF56G9UslePqeYSWq9OkMIBP5xVVKJb3HvySPGRMlXLPmmkqUKRH9UG
	9EPx/0SO90eVBKw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796799941; x=1797404741; bh=
	UXf4g7ZL7UPlTQ/+l80tXTKDdsC6YkRiRd2oe1C8wyk=; b=AIZxGySgCs0QPIrIC9UCTChVSv5
	VUFq3Gvr8CDGPaaEC8bSwMhj7BoHjzpSY7lofG/pGql+TE3Z9T3UEQoCefVrC8COlVfU/HIqZvD
	bCoVjNl52b/dRlQOklXqnC3+Ln2K33F+5L0O+ZPzycAGXox1a1SBo89hbIBPxJN/2K8nx4juaOo
	6MpROFa17ObgiF9lx31JxS8NERnQ2S3ZfSdKummi5ZR5nQv9S52Mtu6Z94yQkMi5GCxFr+C9hMH
	idiamNHEq/lENEKSBa3jK9qLe0BlZnUH1IDQjKmlxqhc/1B/cBOpUWH++F0GZ1E+pCBtso7F9dI
	DcmT2fnHQMoeXkQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <8Wou33pbXLpsi12pXeaaT4Qu4pJC63XbLcIW@talkjune.com>
Date: Wed, 09 Dec 2026 07:05:39 +0000
Subject: [PATCH 1/2] dlm: check the slot count of a status reply against its
 length
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
References: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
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
Content-Transfer-Encoding: 7bit

dlm_slots_copy_in() takes rf_num_slots from the low nodeid's status
reply, which receive_sync_reply() copied into ls_recover_buf, and walks
that many struct rcom_slot entries after the rcom_config without
checking them against the reply's h_length.  rf_num_slots is a 16-bit
value from the wire, while ls_recover_buf is DLM_MAX_SOCKET_BUFSIZE
(4096) bytes, room for 251 slots.  When no listed slot matches a member,
the search for that member reads every entry: a reply that claims more
slots than it carries reads past the message, and one that claims more
than 251 reads past the end of ls_recover_buf, up to about 1 MiB with
65535.  If an entry there holds a member's nodeid, the 16 bits after it
become that member's slot.

receive_rcom_status() sends as many slots as it counts in rf_num_slots,
so a reply from a correct node always carries them.  Reject a reply
whose slots don't fit in its h_length, as a reply with no slots is
rejected.  h_length itself was checked against DLM_MAX_SOCKET_BUFSIZE
when the message was received.

Found and written with an LLM coding assistant.  Tested with KUnit
tests on UML with KASAN that pass crafted status replies to
dlm_receive_rcom() and then call dlm_slots_copy_in() as
dlm_recover_members_wait() does.  On the unpatched tree a reply that
claims 252 slots triggers:

  BUG: KASAN: slab-out-of-bounds in dlm_slots_copy_in+0x39f/0x680
  Read of size 4 at addr 0000000080417000 by task kunit_try_catch/28
  ...
  The buggy address belongs to the object at 0000000080416000
   which belongs to the cache kmalloc-4k of size 4096
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region [0000000080416000, 0000000080417000)

With this patch that reply is rejected, as is one that claims a slot
more than it carries, while replies that carry their slots, up to the
251 that fill ls_recover_buf, give each member its slot as before.  Not
tested on a running cluster.

Fixes: 757a42719635 ("dlm: add node slots and generation")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/dlm/member.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/dlm/member.c b/fs/dlm/member.c
index 3a1c558ce9..e1f6990bc0 100644
--- a/fs/dlm/member.c
+++ b/fs/dlm/member.c
@@ -102,6 +102,7 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
 	struct rcom_slot *ro0, *ro;
 	int our_nodeid = dlm_our_nodeid();
 	int i, num_slots;
+	unsigned int len;
 	uint32_t gen;
 
 	if (!dlm_slots_version(&rc->rc_header))
@@ -118,6 +119,18 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
 	if (!num_slots)
 		return -1;
 
+	/*
+	 * ls_recover_buf holds the reply as received, h_length bytes of it.
+	 * Every slot the reply claims must be inside the message.
+	 */
+	len = le16_to_cpu(rc->rc_header.h_length);
+	if (len < sizeof(struct dlm_rcom) + sizeof(struct rcom_config) +
+		  num_slots * sizeof(struct rcom_slot)) {
+		log_error(ls, "%s num_slots %d too large for length %u",
+			  __func__, num_slots, len);
+		return -1;
+	}
+
 	ro0 = (struct rcom_slot *)(rc->rc_buf + sizeof(struct rcom_config));
 
 	log_slots(ls, gen, num_slots, ro0, NULL, 0);
-- 
2.53.0


