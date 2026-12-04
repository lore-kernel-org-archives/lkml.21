Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397280;
	b=eE+xGVbgUlRnJHV2mu5wsTH5pCxBPoutk5HicJvOYtM72BgcwwxjkPPwhqNWWxUuNGoR
	 /iE3I1ZwgBRYEfXbdg1STwX5uZWbwIIEcFKhsJIw6R9Ibg8ZHb484a0c1s6NRukL0HeuV
	 txIJNW376uSWcZyc7XixbY2YDabe5S+arKGTjbl1mof4d+Dulg+1IV+OsEDIkpfuf8egN
	 PaTZ47ndbQGhXOALaZbLH03K9LfJWE85YutzbSYRKAOYDXg2sA5nnI/t8ACIn50N0RLyV
	 rYgUEPnFs0PTMyV3fKr1rvz6voZnuJQr79+ATCo2PlS5PRGmFQIIz6aQxPgCs6afZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
	b=4xhftnN4Sq5jIRtMTr3wSkYXpDKlLUzHPQJpjEQlwZzcBuyE47QqPWU8CkaRi1uBPXqw
	 rPmkNQTWSHVU7/vx7TMph69rJTNIWozQXMhDH+59DjMaWSNgExHZ2k35bqxvZKRp5Sxy/
	 IZ9O+wTunM8I8wQNQdV0QJ0j2q5g9Mb/uPKS5/9+kg81lUmGW+m2fpKoV07K9/DZTphAW
	 7v8b/PlAvZO/gy6hd3hPLhUsMMgwvvgFpe/zMebuhiUUMlE5k2LluYghkA1aJIA9aBO6m
	 9vPcqhX5EdZhlVB09hZ7gv7V+NFuq4eVZmIkBihkud/JgUJsvtmBCw10BTEVdVUs2dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=aN64KQxg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF18B606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF18B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=aN64KQxg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso743092a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796397279; x=1797002079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
        b=aN64KQxgYC2XZPKXQ8PatfrjGcuMUiH5565T5obp1PN8VaKRJ1c9zq8/vhkBhHHgeL
         qO3OW4eHmxLpdePo50zue7zwqxrraNHzRReDiFrGQrmx4bLbD+D1bfRRD1SBTlSwjUKs
         6FGhjoECSZcoow3BsAng6bUZ11npADmFUQ3g8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397279; x=1797002079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
        b=nlZg2djQYGKu3eHPWnbyOHxxfEQRBgzWkycvgAL2r/OdUk6lsBABY+MCzZZ5mIDI4d
         Xn6MBT65EG6qVEHpKKSw4ZYUSmTJz3DTrK0c0K+4iwj9rw/5NBhiOqfko/XuCGlBu/rp
         BREVmW6RuOjJMd/bs3Gyt4VPC+Y0rZjnxV0oUZq2ibqXkAHN/hngHh1ldUA1t6x0r+JN
         efofBvDtIKOea72nVr7GCHDVaYil2kcIWPXZBr03RcidJLFpzZ2cpJvvcKw0z3JY183+
         kqNQPsYGCA1CDXV+YNmACFTAeYcISjx6OkRdMIvDtnGvImvGx697dIhcAwS+JDA/AfNr
         qMiw==
X-Forwarded-Encrypted: i=1; AL+hErHvijEcRAAsrfRQ1Xw1tTw+nZEcT3gkjzxu+9MtqcUNx1ZJ/VsG+aSveCMtH5hmFYRgWiqldjCHIEufGWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5CAIcXUeGX/j29EaQMXh4wjS0VSLCFN04not98mF5fTVriYYR
	WY2hEl9RbeMwfFQUvpAeVcmCG078+meLmMI54TnZGJXtdWKsaGeLO9+GJJXkljlidrg=
X-Gm-Gg: AZFdTZeNmKfX2h/x+kGmbL0Zbnx/mdWInJ32IGL7JDr2kRiUyY0/URjJ6BPXNZVG0Gc
	ePRmXB0SmF+r5I6YeU17Wt1OFlvQnI0bnOEc/I3tpU0Cw45+OSjItzX0ZMW5ctRa1PGPVVCeoag
	7k87+4vWlK1BI/QfBWSM7gs6vnyjzpn1/yOKZUFmY6doguNZhcTjkIGPIYSBinKenOsQOSIN+cM
	W27nJ66FuEmoHcvUsYl/akWFIbtT0O56Hn0YQj7FrWM+/mklsApb8QplIA9vVK6SLjyTPc+ZRTP
	PnOP2iXWYVB64A6MFPVGiifpUBb28NhFkJW48BfQoch4MuXbFF2JrCtf1rJmCcXvLmXw/Dggmad
	OhpFz7c6pAto83YMbr9Jjs/LoWiGV5X5evT3qy3xdHi0IlgAc7gXQvPUeNmcQf7t+n1nS/AXoew
	QYDYgJeo/Vq5ah4BFcwdER+A/MSJtdePK+aW5dXRcy3Jq4uGiBL9ZgyfZ7FgVeb0nAdZ/kIYOnL
	Cs6iVXIiWZ4+AbmtIG/DzfQjJyaBbNP98WHaeyjLlf7IDDFr1EvSvGDASAtHnONg/ltX3wTwnvz
	DPym+IymSzbATrsYX0T5UoUI+GFdBbAw5ZztI24gJ7bbzuK8sYvKHF4YqY6ro986tTKCIMQhewd
	lAu84zqjCs5j7hH2WTAlyX4jnaIg01Coa31g3r5ATSQdijuQIu9xpPUafMDwbOOUgKS88JACBS+
	jkf7DhvA3P7w==
X-Received: by 2002:a17:90b:58f0:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b5e0650f69mr1936664a91.64.1796397279041;
        Fri, 04 Dec 2026 07:14:39 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm4380285a91.5.2026.12.04.07.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:38 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
Date: Fri,  4 Dec 2026 20:44:32 +0530
Message-Id: <20261204151432.3532539-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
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

ksmbd_compare_user() compares the passkeys of two users over the
length of the first one:

	if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))

Each passkey is allocated by ksmbd_alloc_user() at the hash_sz of its
own login response from the user-space daemon, so the second one can
be shorter.  ntlm_authenticate() makes this comparison when a session
is re-authenticated, valid or expired, between the session's user and
the user just logged in, and when the later login response carried a
smaller hash_sz, memcmp() reads past the end of the new passkey:

  BUG: KASAN: slab-out-of-bounds in memcmp+0x8b/0xb0
  Read of size 8 at addr ffff88805834a120 by task kworker/1:0/26
  Workqueue: ksmbd-io handle_ksmbd_work
   memcmp+0x8b/0xb0 lib/string.c:665
   ksmbd_compare_user+0x82/0xb0 fs/smb/server/mgmt/user_config.c:108
   smb2_sess_setup+0x222d/0x3610 fs/smb/server/smb2pdu.c:2402
   handle_ksmbd_work+0x4d7/0x13d0 fs/smb/server/server.c:223
   process_one_work+0x6f7/0x11a0 kernel/workqueue.c:3497
   worker_thread+0x417/0x7b0 kernel/workqueue.c:3580

  Allocated by task 26:
   __kmalloc_noprof+0x357/0x810 mm/slub.c:5556
   ksmbd_alloc_user+0x122/0x2f0 fs/smb/server/mgmt/user_config.c:60
   ksmbd_login_user+0x7d/0xd0 fs/smb/server/mgmt/user_config.c:28
   smb2_sess_setup+0x2172/0x3610 fs/smb/server/smb2pdu.c:2375

  The buggy address belongs to the object at ffff88805834a120
   which belongs to the cache kmalloc-8 of size 8
  The buggy address is located 0 bytes inside of
   allocated 1-byte region [ffff88805834a120, ffff88805834a121)

Users whose passkeys differ in length are not the same user, so
compare the lengths before the bytes.

The lengths come from the daemon's login responses, so this takes a
daemon that reports a different hash size for the same account on a
later login.  Like the upper bound on hash_sz in ksmbd_alloc_user(),
the check keeps such a response from becoming an out-of-bounds read.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: a58b45a4dbfd ("ksmbd: set RSS capable in FSCTL_QUERY_NETWORK_INTERFACE_INFO")
Closes: https://lore.kernel.org/linux-cifs/ksmbd-compare-user-passkey.20261204@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003) with KASAN, the same config and
image before and after, only this change between the two builds.  The
reproducer plays the user-space daemon over the ksmbd genetlink family,
answers the two LOGIN_REQUESTs for one account with hash_sz 18 and then
1, and re-authenticates an NTLMSSP session over TCP:

  before   KASAN slab-out-of-bounds read in memcmp, from the call at
           smb2pdu.c:2402 (on 7.4-rc5 the same read came from the
           valid-session call, then at smb2pdu.c:2344)
  after    the same program runs to the end, the re-authentication is
           rejected (STATUS_ACCESS_DENIED, as before), no report, twice

 fs/smb/server/mgmt/user_config.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/mgmt/user_config.c b/fs/smb/server/mgmt/user_config.c
index 5efc3d7455b9..2bebf1ca0d80 100644
--- a/fs/smb/server/mgmt/user_config.c
+++ b/fs/smb/server/mgmt/user_config.c
@@ -105,7 +105,8 @@ bool ksmbd_compare_user(struct ksmbd_user *u1, struct ksmbd_user *u2)
 {
 	if (strcmp(u1->name, u2->name))
 		return false;
-	if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))
+	if (u1->passkey_sz != u2->passkey_sz ||
+	    memcmp(u1->passkey, u2->passkey, u1->passkey_sz))
 		return false;
 
 	return true;
-- 
2.34.1

