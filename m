Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839893;
	b=byOodBpXAhRvjbChcckzjAROsizVbfrOfmwpOpv7oFii3SVRr6NHUg3ffoFNXsv3+1cU
	 ch5YGBik+Hyi83pggzxevFE/Vihz6aLNhNZZVxPW9OCx4frtJ1bpLf8rWs3tM9UgQ22bO
	 zcArsF53R49EtTt73p4cb37ms+US4B0BbTJfXcRgdANDqmF+xQSoWOF88Op7YhNq2CnsT
	 rSTxQwmziaP04moJXE91w0ysJ4ZLLZnT+awnXLBw5JWFDa8S0uBgAs+tqeGWCb6FI8Op5
	 9LikuL2AR4+nHTfCBqWaldNPePPYzeEpH8wR8OGtV9qRsNJe9br0HAVgrE0LLU/zCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839893;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2AK6YN16LB2WAIM7BIB3T1SN8FEInq2PlFPawalT9Nk=;
	b=UKf7eUmUTl8PRElsCksu+beo97bnhmZ3/Qyo2gteSsj05740P08/EWAMauLnBUT8Og+F
	 f0rPtOIDgk/x0Dnx+yAYjsgbxK3aGMftTd3rIkzcLbQ/T7PQ3mz3NU+eqxlK6sjbEs4n9
	 9jnW8kU7jw80jdg4ri62Ar4EcBb1sp9apiI9Yiscm7sLl+qHWQcIvq4msprRzp+tmBXcL
	 BGeP5O4Qq/9D8AxfmFrqoB5aj1Iw7bEb0ZF6pkGtyHj7M3jKcPOxzu9unqXDyTGbQ6eIk
	 rXzuk3wNd3SXOHjXwfqt+DKa6jqVOrdb3PeFs3ofbxAYtTcJkXdnon79JSTAdT94z9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RoL4GuCQ;
	arc=none smtp.remote-ip=95.215.58.92
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E89606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E89606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RoL4GuCQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RPRSFCJ9TY7FeJ0zLWeyczVTjt5U6c5mG+t0nGcuxgk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839890; v=1; x=1797444690;
 b=RoL4GuCQNPEUaDQk33MXM6ELvgSbNtA9NtKw+VdnFfdMTY6FcGLvTIDHrdA2Yp3qhkelJFAP
 SaZRTN4akQZ4bRLV76R6lPphWOEWJGsGRiG7wGiPkPhDPXNK3If6/bVyRqnFKFbuY0u3UivfTfu
 S7p65IjxmEUphPUKjTHYJVRI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2bb5cfd48a1b0700;
	Wed, 09 Dec 2026 18:11:30 +0000
X-Mizu-Trace-ID: 2bb5cfd48a1b0700
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] sysctl: add priv to struct ctl_table
Date: Thu, 10 Dec 2026 02:10:47 +0800
Message-Id: <1d5899c159644d7c7a5f7f166d90e722a7c75bf3.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

Callers currently stash handler context in extra1/extra2, which are also
used for range limits. Add a dedicated priv pointer so that context can
be moved out of extra1/extra2 one caller at a time. Both fields stay
for now; no caller is changed here.

With the poll pointer gone, struct ctl_table is back to its previous
size.

Suggested-by: Joel Granados <joel.granados@kernel.org>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 include/linux/sysctl.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/sysctl.h b/include/linux/sysctl.h
index d6f1ec8dcaa9..7001efa5a14c 100644
--- a/include/linux/sysctl.h
+++ b/include/linux/sysctl.h
@@ -209,6 +209,7 @@ struct ctl_table {
 	proc_handler *proc_handler;	/* Callback for text formatting */
 	void *extra1;
 	void *extra2;
+	void *priv;
 } __randomize_layout;
 
 struct ctl_node {
-- 
2.25.1

