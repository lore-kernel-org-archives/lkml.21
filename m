Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014695;
	b=u3gusFXces/8+N+ze9GlS+oeDhvlHMapkkSzIZUvekSs4GTPkk5RPcrboGdZuTpSrYTs
	 l9YDtnkDGDcf6OW/ULn4TJpvr/1rBKgOuu4KBw+OKouKz4h3tEkWHUfcuQvxabJJjPDsp
	 ewBn2BoaOL/FHC3j2d7KXP2FxOvUHFgi/7Y9965BfBioCvcDyvv+vYhRUI+RPpzYyBtjB
	 XLEY/zGRgjrl1rzGGXDh6ImeJ1BQZnsp3ep/SqMqPkGlLTky0X09MBiRL0f57Cti1Pm3a
	 Iju47lJrJBOx6g/3wk9fD1cWlf6GxkdHxs3QkI/9LJJHEWSYF9K614z0s2wDKvjLMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OrdQNI8dtXWbWxj3AVDrBkOZ07KrChFe4jeXabnrpL4=;
	b=jf0GM9hotNl+KwWJqwY+rC85aE/+K69tdSpNJ/aIRhHpDbTf/n8EQuJYnypwp3+aP6o1
	 ZZsEefZwUpQES1GGCFnN1AaMw5eHDwSXiIY+urMvh1m9XRqcdUQLlXotyuEykdEXAUfL2
	 bdBkq7sKmwcMoOBBZocPIHExDQgq4IptEfdF64Tt61fMJlx3osI7VpMNA1hSKRigCBhFp
	 4cJpUyGrtlCfzgqViCN94B7cJrK8PbEVaxtEpWRnmMsQUtP3BgyjIUJvW0UJNWoBhTzGr
	 6NQuWIutcQFswru/Ou7kcnu2ptAWmvrJOlU1SIEij8He3LRVXCN9Maup1Hul3K+RttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="cexUPK4/";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC40B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC40B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cexUPK4/
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-920fed989b2so8443386d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797014693; x=1797619493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrdQNI8dtXWbWxj3AVDrBkOZ07KrChFe4jeXabnrpL4=;
        b=cexUPK4/dNecrEQeuSiSPbgMTXUWJ6Dti8qVyLFvupsukKLjeC/YJksmhCEsdWN6jk
         AgL8BX4/i4LNWXqOZZb3wWfyBVE1PHrdlZva5XZguEz4qlgFHQdNC44DQQgVuS/k4tXT
         7iycDpzS9wENx6jsj0+qWbbAXUQgUZyQSLApa9jj/aLoBhSRMa3NssJX4ziYIdDYiH02
         Mg7AL3ezSAeoU5wn0WKGx3dMcF9mdnRqkwQqoJYbM8ZQiq+MUyEpUT4a5cUq4PKFwy8Q
         TrBX4xNfXWp3rEmTt4MmQje5W2sDPIBby9AvTC/2wEFNAmcPbYaSrzPZzDmaQbzUpJm6
         9f9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014693; x=1797619493;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrdQNI8dtXWbWxj3AVDrBkOZ07KrChFe4jeXabnrpL4=;
        b=K6BE8qTw0GZAIxA5xQdQcDwwUc5G7x2i6gs24nSlgod/nHWrEACInAXK5jD7ZO/E10
         wh4b2XjvNLrJdPOH/9cHEf13+1tYmnXLRdduXyI4/NEapE3eQl1yHOaqMywIEexuHW40
         Fy5md8ALP/CWYmoQzyg53/vPzoRw+kNoSyr7vomnq6oQRMsz6aU0r4KvZr4ulFt9/UOw
         9xoGLkZ/rspvBzWnn4dPpgQAh9q4FB7128FUQhEn7i95ifqFCjk0T8dce8NLTwa5DnCA
         cJUtMZhJGoAVUbeqLlxKv5yofeRFEMih8w/hXDnttSh0VrKDuv4wDQJ6f1zOuNmAq/pF
         Z7LA==
X-Forwarded-Encrypted: i=1; AL+hErFidL31Km+ynnuC1d7KlKhlM+vy1LWQM4egOWQUXqjAuO4HYzgbb82a2JlnOt9/kK1KgmzU9ZB7Z8Puc80=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAKBNIMhrjD9SPlDmMJJWJtY2guGwKrhtv1xJAyJxdzr41r+5E
	EtBE1m6ZinttKS2wAEmBNZ4LPAnWvjuBrSpAAvkAUUvByhLIQEww/xehpjVBcxQzMfI=
X-Gm-Gg: AZFdTZeVNp2Zci+ISrK4wDs5We2EXF7cyYa8hU6Ujn8Bqq8SyY6004rOCFm2z7WiOAj
	C6EzESNuEFntkTYh09xZgHurKqMMrwSLf8UrcRFeW9tMjD1y8NJR+427Y1iNssRsFdUDXeDj9dl
	TSLxhDO7ArS557zMXmGH4qlOgMD1hCY782YJKmKuVhgGAZbj3OM6cNSX24XXnp1H6IbuN/X5AkV
	BdKt5zXPo8W7xi4LIMD8gq3eju+Zdja6y27FhXB9Om061+pD8TEc1AzTasun2R36j5CnK0qeT24
	1QGfMdv4Rr1CY1SrqCHSOIYEKmXaTqrJz3qIKNiDOklf+PvL072VZWkoGQtxrGKUS6xjMRuUvnT
	EOGytPbHSjq1MMGvFNPDHa3Yv0i6fWhNU3Z5AV6Zr1tyck7miKvYZOBwCtWH1RbA/Cfcn3MkC3H
	6MkxAG0T642kQLk4b75orOHGNppocyIfe7joOvSdOI8RokSHLVtugiZtmCJAvAjzW1sPDBQTvck
	BO7xq5/yo4CliwLj9A5DzxfzNGJOnwn4+ddcTjO3iEIHau0V89yBSm4cK16p4hbCIjbsROpJ71v
	gAFr/+WMJMhyFjeJbbhaQdru5UHOW7/W3NfG2DkMMZysU3RqPmVQTgTHZA0+BsjknFyi2CJgRhn
	cSQ==
X-Received: by 2002:a05:6214:598e:b0:921:d3ae:6945 with SMTP id 6a1803df08f44-923e53d91cfmr50276526d6.20.1797014693444;
        Fri, 11 Dec 2026 10:44:53 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eae15esm27529586d6.21.2026.12.11.10.44.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 10:44:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-auth: keep PSK inputs until AUTH_Success2
Date: Fri, 11 Dec 2026 13:44:52 -0500
Message-ID: <20261211184452.74067-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_execute_auth_receive() frees C1, C2 and the session key after
AUTH_Success1, so nvmet_auth_insert_psk() fails with -EINVAL and no TLS
PSK is generated when a host requests secure channel concatenation with
bidirectional authentication. Keep them until AUTH_Success2 and free
them in nvmet_auth_expired_work() if the transaction expires.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with a host patched to request bidirectional concat: the
-EINVAL is gone with the fix, but no TLS connection was completed.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd-auth.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..5a212463b65f 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -29,6 +29,7 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 		 __func__, sq->ctrl->cntlid, sq->qid, sq->dhchap_tid);
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 	sq->dhchap_tid = -1;
+	nvmet_auth_sq_free(sq);
 out_unlock:
 	mutex_unlock(&sq->auth_lock);
 }
@@ -647,7 +648,8 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	status = nvmet_copy_to_sgl(req, 0, d, al);
 	kfree(d);
 done:
-	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
+	    !(ctrl->concat && req->sq->dhchap_s2))
 		nvmet_auth_sq_free(req->sq);
 	else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_FAILURE1) {
 		nvmet_auth_sq_free(req->sq);
-- 
2.53.0

