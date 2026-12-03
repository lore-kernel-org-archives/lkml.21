Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325539;
	b=HtUdFDE1zoIB3USlRxVRcPf8kg94hrvncjmFAK6gi9hA4qJL99fLvcZlhEJ/DhVQVwlQ
	 xOJ66vJ7fAu3ybcY7gJHKcqPs6jByfICBJaLUZpbXNvJlxPwXViEYUNi9ezr9Q001PtD0
	 Uva083zTxDtI6r1xJk6kBdBErJX0blcvMkLXLdP5or4JfbY6TlU8JB2syOrHiG12Lpioy
	 RMj54ACXNnEh6e/UW4tqteNu2AtYVht7CSjvOi0S+9E1uW0p5TZw1GsE8mt1Tf9FdopzS
	 zWabROR9dZ2WN/c6WlEXMv/rghh7zfOsd9Y0io8VqIBOk/6JSLmq+GIb9nJ8IwFTJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325539;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=6HabXncwBNSqVyoSQC3vyp1xwTSEI0e8YnvoIURe4DE=;
	b=sTTb2Su2Fe7eVpQnGii5pCscTXX1PGoZKXKIDBd8qpfUHPJcICqfE0QCMig22ApmfH6g
	 YiGsni9weXIkDs4vhHGbC57UssNz0AJoS5B6GzTggXH57kM/6FLk1X5Wiyta9Ir68zEkl
	 Hnuhq5MXKgHbKmsZIo12XMtuVQ+pP1B3KmkjHoGcnC4mgY0nhIAhJKy3OYrTX+rj0dZBd
	 9pHNeNBmKsnjJgT5Ac/4UeG45iJPiCnU9xJe1xCqaa0ptloQR5qS5Xd6sQnxGaENbYEnK
	 HsvNH06F0J1sv+L8au7Dzr0+MlMh5cTKGoLaI1Uw4n2Y3FLtgR4/We4oGEzxnQWZ7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEVXjzDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB02606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEVXjzDm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5171F0092C;
	Thu,  3 Dec 2026 19:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325538;
	bh=6HabXncwBNSqVyoSQC3vyp1xwTSEI0e8YnvoIURe4DE=;
	h=Date:From:To:Cc:Subject:References;
	b=OEVXjzDmc8OO8D7Mdvk+3U0W8pcyrGKCwXhoaxaKsU/8AyzLXIuMRAEjlSJTSxjr6
	 1SVEl+Sdtbca0+DhHL1IiSkgSykZWqCpPMgxYxpERL4NUwCpqgBCoi87pQIT61vh7e
	 M+XFApC6IN6O7xRZ/JFCMgnwIaELLjGDU3tS+DOPhSgs/uoJpJjp4FWOffvuxGgpwW
	 bGEkf9A0j65TEnh6GuogCv1IjmkRSYCroovvGpeaFlV5Zj3louClmN5rqrGJVsgDMe
	 pMmyglA62wG9KvPrOO/WeVUfvhsm0xHJG0aMhz6zypeQf4abxxMMxaSXWfXk/Dewoh
	 XQpNrIt8HfXKQ==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZCKY-0000000CJ4s-0szb;
	Thu, 03 Dec 2026 14:18:58 -0500
Message-ID: <20261203191858.014107140@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 14:18:39 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Youling Tang <tangyouling@kylinos.cn>
Subject: [for-next][PATCH 2/2] tracefs: Fix typo in a comment of eventfs_entry kerneldoc
References: <20261203191837.131735108@kernel.org>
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

From: Youling Tang <youling.tang@linux.dev>

Fix a typo "evenfs_callback" to "eventfs_callback" in a comment.

Link: https://patch.msgid.link/20261201071721.918308-1-youling.tang@linux.dev
Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 include/linux/tracefs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/tracefs.h b/include/linux/tracefs.h
index 61b0ef3a5efd..f6c77b910bae 100644
--- a/include/linux/tracefs.h
+++ b/include/linux/tracefs.h
@@ -71,7 +71,7 @@ typedef void (*eventfs_release)(const char *name, void *data);
  * @release:	The callback when the fops of the file is released
  * @read_only:	Set if this file can be part of the read-only eventfs file system
  *
- * See evenfs_callback() typedef for how to set up @callback.
+ * See eventfs_callback() typedef for how to set up @callback.
  */
 struct eventfs_entry {
 	const char			*name;
-- 
2.53.0
