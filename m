Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798108417;
	b=489v3L3aerK7G34uMAaQCX0/WmqDyJ02yVB7stGekcqvbam2hQjf8LveoxkiW6O15+o5
	 4D9N4bTJylRhYLai6wouJ/aSFzKcYKiTHKy9APBEv24AWZ6shvy5BItJXcVhYyPqm8sSM
	 2x3wPmzs1eEz5z3IPoCjyh/Z0lwIz5JLozyDyt/riLhUiDUH1eHwxDyDYKYuJFc/4jhkE
	 YFp+dEXIe3atu1X6YxdeM/ixz6w8+XZgCIeZxqsDIBwCqV4nYCR3ydwigKocv5P+vodp3
	 oTrj+emzRaNGlNZxfkVVRFWIxxZiJ3NXJCxPeBnM9LXaD17oVdcKaurOSF9PdxZXnqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=XZ1cMMQqAc/XCQXC4iizQJttsbHnFPlUYXpmMPDcN48=;
	b=ldTMUu4VY5Qglk6kwyjnKVuz7VUeS8oSuV8o1LF5F6eT0aMr0pznlHB1cezt6PwnigJ4
	 Fq1FJ35wC4V8XCrE2OCk0D+Eklq7EN47UmjqS+VgQzKmLohuqDH8HV8JxZzja3BggsED/
	 xUZOlhwInH/Vsdxxkj1NUSrQookfAsphyAib8Optyy9u2rHy6NgsSMnfbhgbb26Y6/sXg
	 w80LKGQHjEs6f1BkQxd/LQ7fBSvjUQKMgr2QB7CCEqQYBrTXfJ93SmM4jkDIBoNHb4+GI
	 MpVTdkNembt8j+Jc49qpktSwEX70UVC8W7IAfIjIp+LjUh4qKjfsIAmOuc9/ulCG0jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=oA3loi32;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DE1606A321;
	Thu, 24 Dec 2026 10:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DE1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=oA3loi32
ARC-Seal: i=1; a=rsa-sha256; t=1798108399; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=evd8CsyGNnJGKfLQCHh7aiX5a8Iu1mpKMdJN8jn6H2eqPQaWbdX0cfmmR35pBXUZqyEtewaQKiiDT8pcbTJW8QbjpnLzY8cmLcg/IGFI5tdt3607/k8uGs7nnsYsxfR/VAvKdXbQoaob3MUuRzvdSxJh2jNF+YMwbYnyoVAk01c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798108399; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XZ1cMMQqAc/XCQXC4iizQJttsbHnFPlUYXpmMPDcN48=; 
	b=HAy5EhRi1kdqmtXeo/bDX3y74IpLLeJAwFD7rqGJmRI95mecW/Nc9TklHBdcwtIZqWRRrEzEpkoLnEf8Qd9ObnofTv9vE1yE5LoKmiQb4hVrMwM+cvboOLW1vTz88O6LftzuVsMyrD2SncVsnMUafUTnXGRLpFfnZsZN5MD+6co=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=oA3loi321AvkW0yN1GMdq2C0yaBYksqHPBlLPcGYTx2OX5K7K8SZFWPR4uTOg5wsrqT2Blbz4fh0ZNGq3V24GcS34pWeiuRRZkRUbvJ5j5SPf2HTscT5SepY6DckGLay27C3EgdC137Ko4Sg+tINUhWkegNkd9Ju+1aZIPvHf58=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=XZ1cMMQqAc/XCQXC4iizQJttsbHnFPlUYXpmMPDcN48=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798108397759385.5654132507293;
	Thu, 24 Dec 2026 11:33:17 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: justin.iurman@gmail.com,
	andrea.mayer@uniroma2.it,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] ipv6: fix entries missing from ioam6 and seg6 dumps
Date: Thu, 24 Dec 2026 10:33:14 +0000
Message-ID: <20261224103316.1996102-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

The generic netlink dumps of IOAM6 namespaces, IOAM6 schemas and SRv6
HMAC keys advance their hash table walk before they know whether the
entry fits in the skb, so each skb boundary loses one entry. Both patches
make the same change: peek at the entry, and advance once it is in the
skb.

Both bugs were found with the help of an AI coding assistant, which also
helped write the fixes. More exactly, I used an Opus 5.6 orchestrator
with Mythos 5.2 subagents.

Each changelog says how the bug was reproduced and the fix tested. The
tests ran on mainline at the base commit below.

Luciano Nery (2):
  ipv6: ioam6: fix entries missing from namespace and schema dumps
  ipv6: sr: fix entries missing from HMAC dumps

 net/ipv6/ioam6.c | 14 ++++++++++----
 net/ipv6/seg6.c  |  7 +++++--
 2 files changed, 15 insertions(+), 6 deletions(-)


base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
-- 
2.47.3

