Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445109;
	b=l/4vtuSatchyIu/TXcwnn5VYDV+L8NlxyLUCLrDWWYAH2FJ2HuUdT6f3v8r/iOlYRMRP
	 L6G6qZ9+hqF638yoF/z+a3SZTyPSy6rLFt4meILd9iMNFA4LG0FDoATgiMlzm8C5Ad4fj
	 /jx24CtQFIcp4ZLRQL5QYTbthKkKHWaaUU5I7GF5RFe0nNkxha4pPVZgKZ4BjbLQud0ZX
	 qeVHFEQbL59Sa2UHFRBXkQT7CFHz49/3Ig8KWBS7z43wwUG182XF2ijcKKMJ1HjwsZGPc
	 /k1Sp9/z3SL8bKbUZ4qw6Snw9LdeE/rIY7gMr0U+AGtr781MVyY8LYttCgtIT7ECYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFb641heDzw7630ChJ0B2lwgqYAbWzR9sk6PHfY1yu4=;
	b=usAVK4oUMCalReVaHvWokro1g8yhNp23i6f9/P/+SyOCq6jo0ZUX4osFwqIWSvqvWlm9
	 tcdzQqQWSDOVYqPTMQpJ0fD7r4RNXD4B6vC6MWBJJ+dYpPMxESrt9HboT3pjpvy+xYOJ8
	 eJYLugoxzr4TEXKb3wDv1SrsvWweyZchWBYJKUpgMd7fKflAUc9YT/j2md/g994pY22HW
	 Q/TO0kX7SxwptL7/DDWfIy3FkTTI7K7Z5lgKQ53RPQvPBv/T6okAmXayF7eV4SQ2fGIqe
	 8pzEtQvyzTe4cf8KKG4wWyiVgzgaLcZyywgfQa+k/FKlHhy9CjlqpErL2xMHYT/pF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BNeOPKBw;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0099B606A33B
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0099B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BNeOPKBw
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso3798903c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796445108; x=1797049908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFb641heDzw7630ChJ0B2lwgqYAbWzR9sk6PHfY1yu4=;
        b=BNeOPKBwmcSKFA28KibUPvibJacFNsd4zj1Jwi7gTi4hARjuZf2NshpQ67HLnHKLBY
         zxhqoUi+sF87ZYLFFpsZzh4L8auuP/bRlBjw2dNZRh8ALvxuGHWpCVPdtjLCdfyBu5m7
         rYHnD7KZz9NL8VbZh1S/0krmbN9O3WW4uE2Ws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796445108; x=1797049908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFb641heDzw7630ChJ0B2lwgqYAbWzR9sk6PHfY1yu4=;
        b=NE20eb2+eCddPic3KDP35oEiLXiaGDHIfPJuAkq8h3mOMSU2KVY3NwAvqUKn2MJ9Ct
         P46pOV+t8asteEWnCgPcyMqW8aAy2PHPo0EiBRli9f6Axrx4Q9d2kPRnjlPe7bGyu0ry
         07G8NKOXR0XB8xHJdzmM/RLKob028Vi7JGm6nlKiRdL9wHVEJjIbo/RSA9Z5e2F1dLO1
         hilqCbiUmDFsvsEXv1OF0yBuQEkpe8/70B4/ULEJRr7zY0TfW+c2HLqwf0WibnZK2fH7
         v1I9Zw18CoQ7YsZVHzb4EypGo2H6FEC3YiH24TyMj6VpGqTtD3c2QLe3Cih3na6JC0/p
         KBOQ==
X-Forwarded-Encrypted: i=1; AL+hErFCG0pnlilxwVeX9IFy0BVlGNjob1XpJt6XRxh5BGSRb5j5GaezMc/fQ2Tz2k/dI0zag2dXW1jMCNQWL+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mlSB3Tmg+WG1W+eFGynS9ZQbcZygFyxYR7qyLYy8eMT9DfLNR
	yoExo94AKuAzOIONRc2ZP8ZbHAqbSqdKfV59LAXrhoptkXp3qYTkiHyIS8tLiz0OVxU=
X-Gm-Gg: AZFdTZfSz8ZVHux6XMF10PXAc/QYdh5+VYvZrwmDGgfB60MyoFasu4tPdMQDzPCjqJT
	qbHKl7hFzjmK/vmw4EZT7NYCyXrLBTgIwwmMrWqhmYnSi0J98RVLT+My+jXotBWYWEKfaIjDkJx
	VpnTYgwciuUwJoipG96kCWJ76LMeXF7e9XaL/nXxYJZcfG6SrqqQnz+Q7cePM68yj/1OJpAmFU+
	KhRPFea5e0gn6jtV8tCH265PsuzhCi3Mn021ZbYGuE3cxuKdar6wGiiD4d8oDo8TA5o+TjQlklF
	ojJc+6+2YSxIfm9oTFNjTcLhaV+BTyt9do+jcYKFh1Isez7vfa8o8aLmne1fTYuEPhvhShnupkj
	C9fsyBc6+kuzOd4LGirIQmQ9uBwpYmyzAtJPqfuSvpMnOPxj9hwJEWdudtaUVnXP3FkberTrehQ
	BbhMkCVP5V1uQJRZJ27KojziiGHt/i6c+uoTbDo7/UCVYdJwqfx4Wv3oJwBtfnVcOkTDX4wXzLy
	6/BntJvmLjowRL/480CWyMzpy4G6wsy+QnpU8P/Tcvl0R593HgdXn+JjuQq19YY1IyQqCKlOtcl
	CKKQe06UAVtU9VfTaqZRTcMIfPuyDcqvmiJu4/jlYricd/HeIviobpEw6XZ/OKlQK0jXQreEjVu
	NzZJrKpUtbEBMweN4Z2CrTc0EV1Lp83zkC2a9eGm14C6IaymCoOgDc+bWmSU8HQ7L
X-Received: by 2002:a05:701a:845d:10b0:1b5:8a6e:8791 with SMTP id a92af1059eb24-1b5d70c0d8cmr3851130c88.7.1796445107994;
        Fri, 04 Dec 2026 20:31:47 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm12516921c88.4.2026.12.04.20.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 20:31:47 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: allocate the encryption AEAD before encrypting a request
Date: Sat,  5 Dec 2026 10:01:42 +0530
Message-Id: <20261205043142.4004783-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-encrypt-without-cipher.20261205@iiitd.ac.in>
References: <cifs-encrypt-without-cipher.20261205@iiitd.ac.in>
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

crypt_message() is handed server->secmech.enc for every request that is
encrypted, and that AEAD is only allocated at negotiate time, by
SMB2_negotiate(), when the server named a cipher:

	if (server->cipher_type && !rc)
		rc = smb3_crypto_aead_allocate(server);

Whether a request is encrypted is decided separately, by
smb3_encryption_required(), from the session's SessionFlags, the share's
ShareFlags and the server's SMB2_GLOBAL_CAP_ENCRYPTION, all of which the
server sets.  A server that negotiates SMB 3.1.1 without an encryption
context, so that no cipher is negotiated, and then sets
SMB2_SESSION_FLAG_ENCRYPT_DATA in the final SESSION_SETUP response or
SHI1005_FLAGS_ENCRYPT_DATA in a TREE_CONNECT response, or sets
SMB2_GLOBAL_CAP_ENCRYPTION in the NEGOTIATE response for a "seal" mount,
makes the client encrypt the next request with a NULL tfm:

  BUG: KASAN: null-ptr-deref in crypto_aead_setkey+0x2c/0x170
  Read of size 8 at addr 0000000000000020 by task poc/9466
   crypto_aead_setkey+0x2c/0x170 crypto/aead.c:47
   crypt_message+0x27b/0x1300 fs/smb/client/smb2ops.c:4876
   smb3_init_transform_rq+0x4bf/0x610 fs/smb/client/smb2ops.c:5003
   smb_send_rqst+0x187/0x300 fs/smb/client/transport.c:419
   compound_send_recv+0x89a/0x1fc0 fs/smb/client/transport.c:1014
   cifs_send_recv+0x43/0x60 fs/smb/client/transport.c:1197
   SMB2_tcon+0x42f/0x1080 fs/smb/client/smb2pdu.c:2252
   cifs_setup_ipc+0x276/0x600 fs/smb/client/connect.c:2099
   cifs_get_smb_ses+0x1070/0x14e0 fs/smb/client/connect.c:2565

Until commit b0abcd65ec54 ("smb: client: fix UAF in async decryption")
crypt_message() called smb3_crypto_aead_allocate() itself, for both
directions.  That commit moved the call into decrypt_raw_data(), for the
receive side, and left the send side to rely on the allocation at
negotiate time.  Allocate in smb3_init_transform_rq() too, as the
receive side does.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: b0abcd65ec54 ("smb: client: fix UAF in async decryption")
Closes: https://lore.kernel.org/linux-cifs/cifs-encrypt-without-cipher.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN; this patch was the only change to
fs/smb/client between the two builds.  The reproducer is a minimal SMB
3.1.1 server on loopback, with no encryption context in its NEGOTIATE
response, and a mount of it:

  before   KASAN null-ptr-deref in crypto_aead_setkey() from
           crypt_message(), for each of: SHI1005_FLAGS_ENCRYPT_DATA on
           the share, SMB2_SESSION_FLAG_ENCRYPT_DATA on the session,
           and SMB2_GLOBAL_CAP_ENCRYPTION with a "seal" mount
  after    the request goes out encrypted, the server (which cannot
           decrypt it) closes the connection, and the mount fails with
           -EHOSTDOWN or -EAGAIN; no report

The patch is against cifs-next (9b62aa64ed00) and applies to mainline.

 fs/smb/client/smb2ops.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a31ad..2ea3a49fc4d5 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5032,7 +5032,18 @@ smb3_init_transform_rq(struct TCP_Server_Info *server, int num_rqst,
 {
 	struct smb2_transform_hdr *tr_hdr = new_rq[0].rq_iov[0].iov_base;
 	unsigned int orig_len = 0;
-	int rc = -ENOMEM;
+	int rc;
+
+	/*
+	 * secmech.enc is only allocated at negotiate time when the server named
+	 * a cipher, but a server can require encryption without one: with the
+	 * session or share ENCRYPT_DATA flag, or SMB2_GLOBAL_CAP_ENCRYPTION and
+	 * no encryption context.  Allocate it here as decrypt_raw_data() does
+	 * for the receive side, rather than pass crypt_message() a NULL tfm.
+	 */
+	rc = smb3_crypto_aead_allocate(server);
+	if (unlikely(rc))
+		return rc;
 
 	for (int i = 1; i < num_rqst; i++) {
 		struct smb_rqst *old = &old_rq[i - 1];
-- 
2.34.1

