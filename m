Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796676633;
	b=K9E3JL3HHHX1LDvS2ryTnNIEO3jLDrYysBZIjmkVJUE6JF6vkAWrtGsmzNXD9PttqhqT
	 /WAoOeckaB9NM/wgKvh4exqAz/zMmNKzUDWZHwT00BKmTMDm1tsS/hZEmu7rc+qEdjxdi
	 3sMTtlqUW6zVUAwuV1O6PSDiIZL0NU0wV7RX3M2OXwdIjujKwmNVlDCGsKyrjAq56ZrPB
	 6bk5ThLlTPgIu/T6bZ6s15eEoF2xFrt8lA8svsjJ9wNktfDNl4BH18NhNX0McZSVfasfU
	 Z4mOIfL7iLlQTtN/0gpt5RQgAoAOOiN5FPeoKxMr97F30n08XEnzfnsUNyFNaP0Rtzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676633;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
	b=obn3s7n7pj5/5YmFHsbkxtmcISJhVk0SiP7m1PBJAGWLBIWqM3FdsrtRQHNROcPnHf9F
	 r4qjeJ8xT40uIqMjwZHvYLoz3fcChyrMiO6QpFcfE2b4Bx7eAyRgs78m+1y9Awko80XV1
	 4A5DvRPaQyBbjG5ePU11r4o5iX0M4h0dlaMOUZmLT3Jd2gmVlIXrDD+VG32yhA1qIDDJy
	 cyMIWsACvqNUXmZ9JUpDYq4rcnTC3CkeKODfLnFbt14mCU4YcFP6l8rMli65R+hu7NTtv
	 COCxioMpnnhJF2lXV7O5bSa044kw1cUgdaX0e5LJz76UXek/kk4PLOQLpMm4XNqASfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yt5xMXkx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="EEaEdf/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B349606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B349606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yt5xMXkx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EEaEdf/+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796676632;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
	b=Yt5xMXkxV9Wzob5ZE8HWya5fehEmJ4bGfMHWGsdMYLBoZUZ7ODl5KnjkwuHTJ/bX03/mOj
	W8664H2RXHcQSPQ+1WvRfI5KEINzhOnw1yAtY5gNqteusYEPROHC5AG+hjmJtzcFi2TXI3
	A+ah0x24asNQM07ArxW5K3jSjgwabSk=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-133-kGR6PjJSOeqRug6GBAvhMg-1; Mon, 7 Dec 2026 20:50:30 +0000
X-MC-Unique: kGR6PjJSOeqRug6GBAvhMg-1
X-Mimecast-MFC-AGG-ID: kGR6PjJSOeqRug6GBAvhMg_1796676630
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bc8181defso68379181cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:50:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796676630; cv=none;
        d=google.com; s=arc-20260327;
        b=epVKvF0QkPMHOQR50q+VzrDLgJAfTVbW0LAKOUHok8Q8zod8mKTlxBfzCD2plLgj/n
         2aJuz27f5iEyaINY9QIMgJuQfmbWLnFsulty14h1jwszxUhr25EeYsOj2+kbWgrVTgfC
         AqEufX4M8VwboVSEFf6453Kg6I4aB0qYv5OyWMU5VmVRQnTCtw+GmP3mMPHkXuVp9KXd
         7v3KTvTNeiIdF0rZqOs/pxOeeSt7KrObfUO19nqKTtsFsD+f9s2x+XfcgJI7ixOQ0Jr+
         8rg8W8isiL7mJwvLpXMQL29eWbvbbOGYqzhsTl360NNrBCQVPaTfuFviAk+jEe2v+FKt
         XROQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
        fh=0GR/M22YXxJ+GE3+r16vcSnYV4CReg7LlQM4M/lztE8=;
        b=sebs1NnA9lWvCYvwgTLgy3bdDdaIdFu1ioxMYFyfoBpV9xG/nEQvRFrJhK8Z9lZChw
         5UCim05N05m6UgYzMS1IACbjXllJVXKrcXcenm+IHUipsWP5QDEfrFViFzdoyKQzx0Jr
         F/ngFz9y31dDbnn8QvseZ29JUuXf7qx4YkPQchYUzJNBNk79tnEWRluZSl4IaSMddqcf
         aWsJ/lQ+gaFYUlI80yUzlnXBXVGR0duErUXRWOHm3ZawRAd3jVdxIyYRPBNDUUmRxuyb
         eyCjfN7e9ck4XA0NSPttrEMQCQcWR2NMjzTzwxouijTnosbnpturiFtPDPG34rwYFGdt
         AIUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796676630; x=1797281430; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
        b=EEaEdf/+bzc0hvEQiSrTT3JOKit7d06Ymijv7IxI26iUG/BYCBGljUFedEfP7Wqkzl
         GUiR83kkHGBsBIfW2IZVTLaSr4irxC4RgKZTtNjC0CpF8DnIryts5b7TShL0fbVUM4wR
         id7JN/x58c74hveQOG2dpS0wyuQ2+DCCiCe0Le9w+8bchnnjQNSBeYhxe5qu93EmxDkF
         RLk6yezma32b5mBdu2JsJZqF7XdKHRgW4+LwBZ9r3YE/NUuYhMwXmUblCMiHt205kQSo
         zvtzIkSbn8uV3Idpt/AcAoeYmpcN+SCfv425ta1LRWIA6w3eCv47xO6b0di+gfpD7tMS
         IKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676630; x=1797281430;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
        b=gtzO5HZ6I4clhlfJFKBZf8bKhPi/jD3Ti/BiJBUvQHCaNZRmCsJahzQt3m2kDLxT59
         BtHiKn9RMycCZWhuRl3CkaTRgLeYX8mW61KztqcibyN6g9EEwxubXHz6XAwXWnSTSyZp
         FOVOwSzLkvf+HATCpgmAh8m3WwDBP/se7Z/HHglqQq7RHJEynlkcMKCRWhIWF39G3gSU
         Px/xm8heD2+KZgneloL2snbPokp9YWZh3K/kNfp+tu7htj+8JL286pbLXGB8RX5UKHpB
         3lZ2K9PKSrZY5yxcw3d4rdqqPmry/qxUdQEN21xPMIiqX4+2hOd5LGJeBYNeqOEo65bT
         AM5A==
X-Forwarded-Encrypted: i=1; AL+hErFz5NjWXSg+XQ5MfoJCk7azwDZhpGI2NG3Gq6C30sKWZOjQN9ZYRTzNZVheYA2B+e0sGgkRmUPqlbkPqx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PpzfIwwwAclEuDQrBQKQ4Md79G2CFIeIqylnh0TyarhNKexWR
	Vc5goqwVtODAhJB2PfFHq9nZpdvh0u6Y6Hu5aeBvrciOGirduZVkkjwy7rMg4/jEhbInbXOZNZD
	jt1/sSoniZyLpPgKRqYmnqxrWvdAtFG2MZgfHi+xVMrhdx861fEizvagx26bplmOF+VpC4z5ZPa
	amzxxiQNFWCWBsNYF47Qz+eIRNFsF95VOkUI5drU0KduoKC6IqnGE=
X-Gm-Gg: AZFdTZdfipub/uqs7k6u3Jzx7tcT6hEAqhqjrFfMX8hRf34MRPVIKynJXpAAS+f0BxV
	3Yu8+i/VPc5mml3EGz6YIUfk3DYApkrxo4hvPcxmx4sjeO1DUcp29I8d/co3BsVUR/Ne+DtGSZR
	ZCN9rzh4IgYvkLckVwPbH8wOmjbUdzd0vkZUbcwyJg1vaXctUVHcbMmjbUjw==
X-Received: by 2002:ac8:6101:0:b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55e384a2e1cmr180413701cf.4.1796676629898;
        Mon, 07 Dec 2026 12:50:29 -0800 (PST)
X-Received: by 2002:ac8:6101:0:b0:535:d4d8:eec2 with SMTP id
 d75a77b69052e-55e384a2e1cmr180413291cf.4.1796676629200; Mon, 07 Dec 2026
 12:50:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Paul Ely <paely@redhat.com>
Date: Mon, 7 Dec 2026 15:50:18 -0500
X-Gm-Features: Aa3M54ouolyBmdYIRWHf1InVP5f16Qhhkx2Bz7rK34yrc5g0rU_0NckKsuWX6Yc
Message-ID: <CA+dkvxQ7t52q5iyRd=uLrQrP+7paGY=6GQq48O2gOJGKUXHWyg@mail.gmail.com>
Subject: Re: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref only
 in UNUSED state
To: Seiji Nishikawa <snishika@redhat.com>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mkp@kernel.org, 
	James.Bottomley@hansenpartnership.com, 
	"nigel.kirkland@broadcom.com" <Nigel.Kirkland@broadcom.com>
Content-Type: text/plain; charset="UTF-8"

From: Seiji Nishikawa <snishika@redhat.com>
To: Justin Tee <justin.tee@broadcom.com>, Paul Ely <paul.ely@broadcom.com>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
"Martin K. Petersen" <mkp@kernel.org>,
linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
Seiji Nishikawa <snishika@redhat.com>
Subject: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref
only in UNUSED state
Date: Mon, 30 Nov 2026 16:34:09 +0900 [thread overview]
Message-ID: <20261130073409.232816-1-snishika@redhat.com> (raw)

lpfc_dev_loss_tmo_callbk() crashes with a NULL pointer dereference on
the Fabric Controller ndlp (DID xfffffd) when dev_loss_tmo expires 30
seconds after a link down. The ndlp was already freed right after the
link down:

0279 lpfc_nlp_release: ndlp: xXXXXXXXXXXXXXXXX did fffffd refcnt:0 rpi:3
**** lpfc_rport_invalid: Null vport on ndlp xXXXXXXXXXXXXXXXX, DID
xfffffd rport xXXXXXXXXXXXXXXXX SID xffffffff
BUG: kernel NULL pointer dereference, address: 0000000000000000
...
RIP: 0010:lpfc_dev_loss_tmo_callbk+0x54/0x5c0 [lpfc]

The ndlp is freed early because it has one reference less than it
should before the link goes down. On a port that does not crash, the
Fabric Controller ndlp has nlp_flag x80000000 and refcnt 3 at rport
unregister:

0211 DSM in event xc on NPort xfffffd in state 6 rpi x3 Data: x80000000 x5
3184 rport unregister xfffffd, rport xXXXXXXXXXXXXXXXX xptflg x2 refcnt 3

On the port that crashes, it has nlp_flag x80010000 and refcnt 2. Bit
x10000 is NLP_DROPPED, which means the initial reference was put:

0211 DSM in event xc on NPort xfffffd in state 6 rpi x3 Data: x80010000 x5
3184 rport unregister xfffffd, rport xXXXXXXXXXXXXXXXX xptflg x2 refcnt 2

Commit 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric
Controller ndlps") added a put of the initial reference of the Fabric
Controller ndlp in lpfc_cmpl_els_disc_cmd():

        if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
            !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
            !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
                lpfc_nlp_put(ndlp);

Its commit message says this is for an ndlp that remains in UNUSED
state, but the code does not check the ndlp state. It runs when an ELS
discovery cmd completes with an error and SCSI_XPT_REGD is not set. But
SCSI_XPT_REGD is not set while the REG_LOGIN issued by
lpfc_reg_fab_ctrl_node() has not finished. If the ELS discovery cmd
fails during that time, the initial reference is put on an ndlp that is
in use.

This is not the problem fixed by commit 8dbdaf88f4b9 ("scsi: lpfc:
Update correct ndlp refcnt when rejecting an unsolicited PLOGI"). The
crash happens with and without that commit.

Put the initial reference only when the ndlp is in UNUSED state.

Fixes: 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric
Controller ndlps")
Assisted-by: LLM
Signed-off-by: Seiji Nishikawa <snishika@redhat.com>
---
 drivers/scsi/lpfc/lpfc_els.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 804aa7509b69..b1c0e23e6271 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -3491,10 +3491,12 @@ lpfc_cmpl_els_disc_cmd(struct lpfc_hba *phba,
struct lpfc_iocbq *cmdiocb,
  ulp_status, ulp_word4);

  /* In the case where the ELS cmd completes with an error and
- * the node does not have RPI registered, the node is
- * outstanding and should put its initial reference.
+ * the node is in UNUSED state and not registered with the
+ * SCSI transport, the node is not in use, so put its initial
+ * reference.
  */
  if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
+    ndlp->nlp_state == NLP_STE_UNUSED_NODE &&
     !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
     !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
  lpfc_nlp_put(ndlp);

Seiji,
How was this uncovered and how did you test the fix? This has been an
area of focus for Broadcom and I need to test it.

Thanks
Paul
