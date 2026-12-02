Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199072;
	b=UvpJwR+pRowTmCZFD0AAJxFPR2tdXQJKzt2WaPVD2GbIGFqTGzS/n+NAa1H+D3VSkpjq
	 u2hOQf2wpBKUUxoZr3oPGKPC0b8CFqLrsFCGsinOYpj6NDetv1aqHydUvFySUF3fwNlIX
	 uFQrkDYHzcatFS54UXZXdl1f/v2/sGEwtBmUGurr4hv/s+cbnrx6wVQ2qW0sUOgY0q+X5
	 cY/W9sN3tXbrdyXjN2x0j1hZkSjv/Ct1rqmNM5JphsubxF/ndOUnLFAeIArK2sESh2JKF
	 eo+q1FAPGh0eUBwBzJXXVGna9YZqefBd0mfUXs6VHcuMn2bVLvd640Vdwkuc1xlq+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199072;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=OqA3xpYei8ARdh65kpUGHPmfcfpJruJqOKhVBLH/tGo=;
	b=RErGndPY52uIlo+pC1slRsHq7Sl13Kkwq9w4OG93vZNfsRGAgQ1s831Sc6MT9JEF7z0x
	 63LD8BVXz8054qxeGwBq+xHcvtUvZN0MmijfqDl2AUNC+zhXj+yT2Zh8JDFWARNmUMNPw
	 VKHqFA4obJuShXW9OiP/G2Fw05ew3H62+qBMHhiSzIRezjfr+GVMCFbw3/2JmeBypC8dV
	 K/Vbfwpj6o4mCVzaOd/6ZqMISdzo9NAMnDmCQ+gHUzhdfNT/34gDz+ejg6msbe+79Qg9z
	 syLbgD4XLQb4SKzPlkU82GbnHV7AYtQ6GTN118Mu4s3H7oJH19yRdQuOGNrAbTsbS0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXuVx7Vo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAFD606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXuVx7Vo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E47A1F00893;
	Wed,  2 Dec 2026 08:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199071;
	bh=OqA3xpYei8ARdh65kpUGHPmfcfpJruJqOKhVBLH/tGo=;
	h=Date:From:To:Cc:Subject:References;
	b=hXuVx7VoqG/MzNMM4gMFM70mPWxvkiwIOAxE+OuRrvyIA9Ekgp+kWXsM+//0zF++Y
	 v6VwyQrKlEXgGAOo6RQzEhDIS5ndPkzFFUV1A1QnspstZF7POw86fxMl9b/c79G9+o
	 XqyaUsJH6st0Xrz1HubUkO+GZLCMg5zdq86HPB14iM9v7MtqY2j+rcSD3QJZD69EK0
	 zPos+JLe4mV9K2Fh68HHPBWfm+xB5oUpgVyB6XUI2TJa7gM71sSalsyreYHTHKE+4o
	 DLM7kPtwPi5bDzvaUU4wzhDBsS3r9bgkjK2pjIzQ6v8p3MecWEvPXOjINjnJerc89G
	 1mcM9p99l15VA==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfQk-0000000AExY-4Bec;
	Wed, 02 Dec 2026 03:11:11 -0500
Message-ID: <20261202081110.804172902@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:10:41 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Vincent Donnefort <vdonnefort@google.com>,
 Zhu Jun <zhujun2@cmss.chinamobile.com>
Subject: [for-next][PATCH 3/3] ring-buffer: Annotate the speculative iterator event copy
References: <20261202081038.604861818@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

A non-consuming iterator speculatively copies an event while a writer
may overwrite its page. The reader lock excludes other readers, but not
writers, so KCSAN reports the concurrent memcpy() and event reservation
accesses.

The iterator already validates the page stamp and committed size after
the copy and retries if the page changed. This makes the race intentional
and the KCSAN report a false positive. Mark the speculative copy with
data_race() to document the allowed access and suppress the report.

Link: https://patch.msgid.link/20261113083446.177306-1-zhujun2@cmss.chinamobile.com
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/ring_buffer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 5c08a755d29d..f4090e25b910 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -3575,7 +3575,8 @@ rb_iter_head_event(struct ring_buffer_iter *iter)
 		/* Writer corrupted the read? */
 		goto reset;
 
-	memcpy(iter->event, event, length);
+	/* The page stamp below detects a concurrent overwrite of this copy. */
+	data_race(memcpy(iter->event, event, length));
 	/*
 	 * If the page stamp is still the same after this rmb() then the
 	 * event was safely copied without the writer entering the page.
-- 
2.53.0
