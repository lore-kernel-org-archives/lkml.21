Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628495;
	b=bvbeXFsJsUOy3T+l2OE+aOvt3oSukBJx3Dl5fjlRC7UDU1PqwUm2HakzlE+M3dL7wcez
	 6205HP+5KgMSlM2aSmuJtJIOhPn1H7IcX632XcW1h+iUsDM+7TWgZMznwUzgPDru55FwH
	 9a3vlqzXL+uB2pOSL7vWkOnthNR4G2fG9UAUG6D8REHjTdR8JbXjVkJKEYvZRuRX5YEVV
	 02ul3lA+Vk86L1GWidJtj3I2mVf08mjL1whLhJ+mMQIfQkbyMKHfIq3ybPu+7S6CerCkT
	 auYH4hr6crCFODxVo3nnls6PvFyhdH3KXDikGnz/0W71mCPSxOrosN8j9d7CVo0cDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
	b=vTJ/lp8S4SfVrcUkTzJcCD61yH20bordhpTDLgTv69gcIihumTn9w2UujdBV13i/eV7N
	 PaPOU94S7nRHhkrO3IunUqReqI9+FFvdTBc1j2vmzHvxsLa1n9QPmQk9WUA0qqhfxcFWE
	 Nh8AF3npvj8a1bDCXrof+TZPXKfy/gtOSWhbZd47Jl8iKpKKhzrFiMQafJ1ovnW/rKzWe
	 5wLNRJ6FClLgRY1MmoQ0GumdIP2p7b0yuzSmnGXvojaDM2wJ/R1NI3fcS0amFpZDjQzAV
	 hINfkM0HdmQ5Nz+1qXt2lo4YfbUVDdVHe9HML1zO9gPX69TvfpHeG4mvEyJSygDkZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kyq/iyug";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5503606A6B0
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5503606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyq/iyug
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1178885f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628493; x=1798233293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
        b=kyq/iyugwRsQalJxKggiq7B44XIZZw/w9jTdn0icjIg8qvXLqFFRaAwspyPP9GJJUN
         X4pj1h73LAoNPGmyV1Ikt6qrnlN2SA6eiaSjuusU5nKe0P8EanN9nxDxkS72URqeB1Ug
         +IfJ9jknvOdB7nmGjRQapM1zdtQ77cM3IevCQco37VjScD+C0xhnFGPF31dZah2P0BRo
         NKNtZpi87X3bsPi0LRS9WwaKrry0Av0TSrBzRKLy2D8JlWPfzirzjjSYKxWnFIK1QtT6
         KPcqx5eAUSO6izkc/Y2xaUaHKZSfaitnuNmB8mTMt48rMprBwVvbInJjTUxK9bShpku5
         nFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628493; x=1798233293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
        b=aiAdsN28rJ833Gu1h7UOucrugn/rmDffnnXvhzMPDkB9AV3ZnT5VnsYxojRWc5SLzd
         mDRaT8tk4KbCPgUsgjLPwocGcPNjWZXiTe8OQWEjpsSdwMKSWP9cgoZ5SmorAlmrYgoF
         L99X470MDETRxDnU3XNQVBHTDqMlFBZOlcL7ca3MCj9YT6g+ycaUnxviT2uN3vQ66qln
         FyB0UURViW7do+QbyAt5O22bL/On7lK+MFClARwvbqmoT5OrmzjonEa8LF0CAh3/WaDD
         mEoKq3ITMJ2yFLdR7Jo5W56hG6Mptn+AiT3FlQjHmAg4iXEL2u7SfczRDVw/kx9J5m4L
         Q1mg==
X-Forwarded-Encrypted: i=1; AL+hErE+t2Xv69oh+1FUfmCk9lRzSwzYV/ckXTfIzUSYSFV4W/mKXIi3rjRHvDh3ZAPVFxRhs0AqKdMH5pSBS3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYtYMGhXS2J8aaJHB3ZBRZb8nPjtb2MSGoKtmTqfwzEIR3BR1q
	10M6rqy+aduj96tV2r+R5LUKtrJqYinvJcUKGA+/Wqf4+VEG3n0inS8=
X-Gm-Gg: AZFdTZf2UXq096n9BPWnjTvCgSimHgKqfOfBakF+K5FDSHLto90+mLTtVU8vusfD20k
	mcCthizpBjYT+BtcoC0X8dN0kUCkQtbnLw9/lRfCCwHtjzRIvAeAAHNEnVIKZ8QTHFeGKYKYoX5
	PYXFyef5RNSo+Lw7S3FwqYeGCGQQ7ZE+TEvUwVwU0N/KCl+v+pTX+VZ5LN7Su8rW0V7072De1oM
	c/e20rlCbDoUmFSy3i/XOTc1mXr7yq835XRLdJJYEdEpC0l2A6Z2N4EwsjiebokXium+bDeZeGR
	W5zJgif/cbDgJHq2O49phJiYtgitf/jyF5vtLemkMUz8KuBZzK1iaYyjhJS5L4+FIb1trQ7F+Q6
	S8+to06+QedNa5H9mvjC+88Lq0JMkITaEiy5ysVisPB5ZcqNaMkLxUT7OQd9MzlV5xOQQz65hJg
	Nq/z/bdu8XR6/c7NyMXzx3JfMpoksGLf1ZFEh7AafkE6Joz0wJ4v5MXbdWEnzjo8BMSDBPF0rXI
	3xOo2n35d6zGKfkE3OMHSlaIFytQjccpUVcLr1GwfCpEhHVfHYNxJFn4FsHalhU5ehPIVkWuAPj
	0qKkL0p4SrcJ726A5CMG4ZT1bSBVr5ruQ0je
X-Received: by 2002:a05:6000:230a:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4ec1edcc4c1mr11589000f8f.53.1797628493044;
        Fri, 18 Dec 2026 13:14:53 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 5/5] netfilter: nf_log_syslog: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:41 +0000
Message-ID: <20261218211441.2833814-6-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

nf_log_dump_sk_uid_gid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: 5663ac3e54816 ("netfilter: nf_log_syslog: no longer acquire sk_callback_lock in nf_log_dump_sk_uid_gid()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nf_log_syslog.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/net/netfilter/nf_log_syslog.c b/net/netfilter/nf_log_syslog.c
index c3fd398ffcd77..dd15409100eba 100644
--- a/net/netfilter/nf_log_syslog.c
+++ b/net/netfilter/nf_log_syslog.c
@@ -6,6 +6,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/kernel.h>
+#include <linux/fs.h>
 #include <linux/module.h>
 #include <linux/spinlock.h>
 #include <linux/skbuff.h>
@@ -168,25 +169,24 @@ static struct nf_logger nf_arp_logger __read_mostly = {
 static void nf_log_dump_sk_uid_gid(struct net *net, struct nf_log_buf *m,
 				   struct sock *sk)
 {
-	const struct socket *sock;
-	const struct file *file;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk || !sk_fullsock(sk) || !net_eq(net, sock_net(sk)))
 		return;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
-	if (file) {
-		const struct cred *cred = file->f_cred;
-
-		nf_log_buf_add(m, "UID=%u GID=%u ",
-			       from_kuid_munged(&init_user_ns, cred->fsuid),
-			       from_kgid_munged(&init_user_ns, cred->fsgid));
+	if (sock) {
+		file = get_file_active(&sock->file);
+		if (file) {
+			uid_t uid = from_kuid_munged(&init_user_ns,
+						    file->f_cred->fsuid);
+			gid_t gid = from_kgid_munged(&init_user_ns,
+						    file->f_cred->fsgid);
+
+			fput(file);
+			nf_log_buf_add(m, "UID=%u GID=%u ", uid, gid);
+		}
 	}
 }
 
-- 
2.47.3

