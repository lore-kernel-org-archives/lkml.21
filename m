Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181377;
	b=gYURUoc5pRne1Ca7sRW/TVZFhY1Tk45UDt44IoeDDJCgRHoaQWH4nCSQbmxNtXF3F3x+
	 S+6N+cDKGfGslT+E0cRem1CRnfFbk3LR/6cDbeo2naDO0vjKceq/2xShZ8DBWp6HEqSRO
	 Kn+3ujmjlrWA7fFTh2LC/ikutREMXdO5th5Ly/wqBiy/qWnPoR/R3NeXRzr15krP0lKvl
	 ScDInY8kFlBugmYq27aw5DsWDNj9m+Z/+PvMpUpWLNEjkFovPGnGzKCvhG+9iRdP0rFBP
	 xGVqjYggWmxzwzyCIItF6UHCQP/lB/shXni3npa2e7kno+o5QflLzUKIFRPXfost7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6RhpodHcFhR4atoBM9YdqyJPojWi5y/TOvm22ym0nfw=;
	b=NNAiGbtppt7Li73cU0McXhyqQpbt/W02L7kHhbFkuvZwbnObOVY486GudeHa3SSR309g
	 PW2c3/BJgC8hqirTZiqT3+gUBv5/Qmp1KHGWtXl8VuP4xE53ewHz2v/gvo2WZBo0l+Qsr
	 TdV5XsRyjRA3FdqgM1Lb2H6f24lw1XcpryiGx2WRCZNpYmMs4m6O6LLMMRV7y2NxOaqRn
	 6sMcMyzFSMuAqGxF/btDoSuKpjfSAVQA5NXp78+yQM/KnuR+jKoKMdvtmfwJApvRB2kRU
	 Q2ezJjs2rObulFDuy3qO2ukUy8kaSlyx4YGIOaq8O9sVfnpM4FdTLrZmfEYgUmS9qGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNG5GNVl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A125606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A125606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNG5GNVl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so94048115e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181375; x=1796786175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RhpodHcFhR4atoBM9YdqyJPojWi5y/TOvm22ym0nfw=;
        b=xNG5GNVlGSqzharkw+fc4GrXAiFhYeXpBa6VlZK8HOulR+Aghw8tHn8rEIGyVyvVkl
         u49bNQ+tHiNc70t6yKYhDbsifjjoqlBigI1/aJSMBo293tuWYV+io33hV5NT6QKmTw2K
         ZfJmKQ95kif0vFSfqRswAEOnqocgfcsLxK5iHGhjiSIOYUYf0S0vbm8Lo7v0o8e3LkyU
         0J3io5rj4zfyjR3gemFxXUQDxbUkDhWDuqBkkGIRelETCOkU18M5B69qOCmnK4wx252e
         xwIPU91JFDBUkLx2COOePMMu16ubGz4kkVdMg32dg0kJhfjfH+8SbjxMjaBCSL5b16EE
         Oi/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181375; x=1796786175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RhpodHcFhR4atoBM9YdqyJPojWi5y/TOvm22ym0nfw=;
        b=hS3br7Ex6ODwSosVbGUQpboDUHwWZnuQ46E7Rgn7jvZxVwGv59xvHIjm7BZ9QtSKzC
         /npi41lj/eIuW334Uokb/i0qmX96j7Q2yxkz5inO0bdN0YxKIzzXokzYwJVpVSxt/ag5
         fAI2ZeAEh3bNGFcr3sYgd8GNbJm4EM+598fwZ0HpbjjeCg1+2NXTf8kxZ9e1gbUCrN73
         yNIqFfSPUnEZfaQVdvMCzgfYTAmT1HojnSiNgvy4UW04mH62pCBJfULE2I7jLW/8SY1Z
         XIy1SLzHMkTK4FfMiK9fO/usHEY540o11CO4JSi2613UWoz6hLwhL8dQ9ARplvti9g7m
         5Cyw==
X-Gm-Message-State: APuU4Z/yzX10QSfao0eLBcuAOXJmg+OYJjO4OVYE8XECkN2gooVv4ugV
	qRMHEFIkiskqw2W7K0yXmNK0MQ/XAZ0J/EppkhhD37whiwXrysmOgfFjKAl+VBrxKEx9KAtS
X-Gm-Gg: AZFdTZcbw1EKCtnK4xBO8R3xb8mn5RqOHy1ATJicvkETwbi8XkjaVGnrX42Dds3vg7B
	g6/DlWgwxYHFghWK8h7VeOAZgclv4dRB6S8ZuE13QXieuXFElFZAh7S1AC05sMK66bkZEc3etAc
	H5sDAYUeG1Mp8Owb9Ov5XC6T9gUtvbMI3aEG/UjVuvOnZxU/MzYpKHZFKwX9u6mqjOaYs5n1cIK
	o17aNo8NbDttOenhse9bfgUG5s7IPzHkA5sPB90YZXDmwlp+LhQMZ4moy1dU+s6J5+reuCNuvew
	Vr61iAHnf7vEQFO/3DBROnzYEAwE4VVmbwH4XS90PWnNJdj18F0oDbW6a51xgBDRNTPMEPBT1kX
	Lu+1ttpoo3RuJJsV7bpOKVBKO+hI7MWR7Q6G0zKB1dqbURzdSiX6KLCHNVbJV/2ESe0PwoLyD8O
	C4gLOQQrvamAzc2e39Rq3auKDJC0fOL1od7jSCcplg3P4G+OMgjOic5gEpgtT9yhqF5c7QtJMBp
	AoEeL1EP2z6Nx4eNCADhGGCCL7Qr3Py5l7QDlGD2h2UNRoDE39SDg4J9cbTzURlcvpxd17RTDIr
	Ve6BPsH4ia1GhWwEI0WlH1iWYKoQmCABTTfU0Q==
X-Received: by 2002:a05:600c:4e16:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bb88813024mr774135375e9.25.1796181374953;
        Tue, 01 Dec 2026 19:16:14 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:13 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>,
	gfs2@lists.linux.dev
Subject: [RFC PATCH v2 13/22] dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
Date: Wed,  2 Dec 2026 03:15:16 +0000
Message-ID: <20261202031533.1665444-14-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON().

Check DLM_MAX_SOCKET_BUFSIZE against PAGE_SIZE_MIN in
dlm_lowcomms_new_msg() so that the message buffer fits in a page for
every supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/dlm/lowcomms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/dlm/lowcomms.c b/fs/dlm/lowcomms.c
index 3929b164dc0d..d991a47d8392 100644
--- a/fs/dlm/lowcomms.c
+++ b/fs/dlm/lowcomms.c
@@ -1266,7 +1266,7 @@ struct dlm_msg *dlm_lowcomms_new_msg(int nodeid, int len, char **ppc,
 
 	if (len > DLM_MAX_SOCKET_BUFSIZE ||
 	    len < sizeof(struct dlm_header)) {
-		BUILD_BUG_ON(PAGE_SIZE < DLM_MAX_SOCKET_BUFSIZE);
+		BUILD_BUG_ON(PAGE_SIZE_MIN < DLM_MAX_SOCKET_BUFSIZE);
 		log_print("failed to allocate a buffer of size %d", len);
 		WARN_ON_ONCE(1);
 		return NULL;
