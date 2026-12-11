Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004289;
	b=p3lC6ZNCuvilaYJlGwemkfAj77z7RjvKOpEWSqPfvEQO9cddvwgeiMpKI6LlWLrdn21r
	 0NnHPu4cBAFcDCdO1+Gl4qqJQertUTstS0GZjJOEaMS5cYRK6qfNKA+TNLICjwpVI1IL9
	 /3i8GZN6cQ4DH3OV3ImT1PqGOx3p3+CUWdquSGxmwS2CW3VTCpA+rOJvCyuo6JleEbkFm
	 vVo21xU5esdCJcZd+LFl8dGeZhnal8wQ6HvVtuGhylAAbXINp0iVNNykKHUhvsjmVs4Os
	 KcLjcqfRnYgGmKVDb0QPILh9Xb61LmFt5D2URAXa82/21iKYaKnthJ0pxWe+AoCY/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004289;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zPXG9RN6/TbLpKnGHUAaboqA4rHok8snj2N4kyowOu8=;
	b=O3+O1Oxcy7xEAyMKlt4nQ4u3GlePCvBxjcFyZPDBLslRO0pX/Q17DG4ciljZ18Z8OUY/
	 4XdrHONPn/UNUOtcPoI9KTm3E33J0wpOkqkgTcKkRphc+Bp4oIdjvjR8gFZgheIZ5xW5+
	 633IdqQ+NmNU3swblhRYNcK5MQCJ3KpkCqSdvpjbQ6TigXHOOa4GUQ7DV1jdTSDjYapKk
	 KL3qcaieDqLWz+17Br6Z2y8qWx7dtK0SIvNVBoi3kyaRHrOHeesH+R5W6NvawksMuKr8y
	 5LfGyGAsMyA3uPO5FFySw9uy9jx8D37Ckm6vFsPf5+BRCTsPS6/zJIHytSgu7twuIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d8tIK0fW;
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBBE606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d8tIK0fW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2Lzpu07yVmxuE8jzG/otU24TYe8Zv5cgOo7iUOcgLjw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797004286; v=1; x=1797609086;
 b=d8tIK0fWtubg9m4Kl8S1HtdBr+gTTTp47F5bbWx78Ys6OTsz9hWGElnjN/crxL2Y8ZHe1KQ2
 m+pA3R5W1pIWS8MIJH5+Z9tocP7eEo1eCSFaYsyM2UvKv4F/TvHsZRCfv1huHeOj6R4JIBFMmXg
 khpRkgvIXdXLU17d7wl686FU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c931c49214c3de70;
	Fri, 11 Dec 2026 15:51:26 +0000
X-Mizu-Trace-ID: c931c49214c3de70
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 15:51:26 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: pablo@pablofraile.net
CC: brauner@kernel.org, jkoolstra@xs4all.nl, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] userns: Remove obsolete init_user_ns refcount comment
In-Reply-To: <20261211-rm-init-user-ns-comment-v1-1-ca9d004d0e1a@pablofraile.net>
Message-ID: <E1657FEC-22ED-4938-8E2F-1191D8517344@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 11 December 2026 12:54:12 GMT, Pablo Fraile Alonso
<pablo@pablofraile.net> wrote:
>Since commit c2bbd2db521b ("ns: drop custom reference count
>initialization for initial namespaces"), the reference count of
>init_user_ns is initialized to one and remains constant.
>
>Remove the obsolete comment describing its former initial reference
>count of three.
>

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>Signed-off-by: Pablo Fraile Alonso <pablo@pablofraile.net>
>---
> kernel/user.c | 4 ----
> 1 file changed, 4 deletions(-)
>
>diff --git a/kernel/user.c b/kernel/user.c
>index 21bafdc11379..8dfee49443b0 100644
>--- a/kernel/user.c
>+++ b/kernel/user.c
>@@ -30,10 +30,6 @@ struct binfmt_misc init_binfmt_misc = {
> EXPORT_SYMBOL_GPL(init_binfmt_misc);
> #endif
> 
>-/*
>- * userns count is 1 for root user, 1 for init_uts_ns,
>- * and 1 for... ?
>- */

I like

> struct user_namespace init_user_ns = {
> 	.ns = NS_COMMON_INIT(init_user_ns),
> 	.uid_map = {
>
>---
>base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>change-id: 20261211-rm-init-user-ns-comment-5b226ac18fab
>
>Best regards,
>--  
>Pablo Fraile Alonso <pablo@pablofraile.net>
>
>
>


--- Thanks!
