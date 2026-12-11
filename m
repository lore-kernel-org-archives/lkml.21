Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796951874;
	b=KdGkd+Sk9d7KWaxphm1vgwDjvNM2guE9Op55XkAoZAi0hDX5beEsyM2rPWBYTBWDFDLG
	 6lP7r4DpzJeIl+iwuaMOLufHCMbEWtKcoxneuIPyK7cM6uXJetEIzw5fQ5JswgEf3/Se+
	 LFquJnYsmxEdUcKdlkR3WnCEhPtumVN/VZ/LHKXRq91SiGJtn7xMuG3memq32fcv/pFMc
	 GhjpnbGWZgqJNHxofKl+GAADdN8MCHcQi+mFVeafvGIlnnAORuI6BpOjKOvdrZUplsFHw
	 V1y0o0pJYfzEk4vnuw6meXyLypE9gGD7tv7bHylS4KPLHccbB10MfUwe3hoUShR5sAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951874;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MmuvudRv0oCXGeFF2OQJM38OBV5iIaYWFlXUuFjPVbQ=;
	b=eXSQnIL83Az6k5Oa8Ke4Wxwc9pbJXXBFxFB+AguK89RdCLwQyIwIrNezoHZ1yEUxbxqY
	 6LAl+Q0bmVTIHMZQT39it5zh86lDOE/JgVWWtQQa2zKC0IT8mlgVBdDdfUR/YiyeFf6j6
	 e5UKrrdDIDERzqhBy4IBNRa1PiuEQ8roBkUQFe9X5pDdrHkRBjbVOOn3KqezlS8r1hqH0
	 i2LZYiOJdm7whjwmhFrSAenurtrvkzzt5Plgrr/TcyPIa8bpNEnS7+z6rKwa0Gpf1sJ/D
	 KcdLdwqyoYSqtqr8l8lKBZdR+Qes13dKFSkAOrq4A7Bmhf04/xAwOycnOmkeGv81tUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp5o56Z4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D62606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp5o56Z4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796951874;
	b=jOq2F9SJtXcJO4NMIi+Njid6zydiv21U/EnulI58ownuKx8qwrCZWo//MP3qm1SGOOxo
	 1CWNdsqla5Bx9GAzCSCpolO5yievVvfhtx7MwgWIyl82KTRRsNXyKTEoTfYQvrJ8P2GGq
	 g1LuaaX+cI0vJ4y8O7CxVRB30K13gI2h7pJ7fCqrhyo5sNa3x+rQ8lRbURMvagmObusSC
	 0gQ/UKO9z3NBnb39IfUl/ib9W2DsBfTZLnxYgdRYUjbbsb/BBjzS97d1KlWxqXkWylpos
	 AxO01gqkW4470upS2aLn4GUyAF4v75D5+vz6s70mh3vv8hVmx4faedBUiR9wSIebTlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796951874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MmuvudRv0oCXGeFF2OQJM38OBV5iIaYWFlXUuFjPVbQ=;
	b=17fqpHsde2a2rsqBAFpDvzxvA19FFUha7uQ9wA5y42J9m36dYFgxvY3j18Q/M+FKsAjR
	 S8pLVWDRA3zBaksIAbMiFZ/pX4vIctjlRyAya5bo3KJ5Ojo1IjHy4txLb68n0fbxdaGR/
	 JTMFSYeoUHGBpLuX+qEQDlebtvapQVm/Dj4dCOiV1b2SoG7R3qNYolYLIqPV0RCHVht/K
	 YGZYhNLqIJtwn9ktLnlju8dufTIbyRIOA+EvA0eNwaJ7mo199xm0DeoeHNshiEeYkfgXN
	 Qio0DMsFmfn11La5Rm2HaDGuov5RfthRWpV7XrNIykgVHzgcvjyGpVtRAluY32yPO6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F04181F0092B;
	Fri, 11 Dec 2026 01:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951874;
	bh=MmuvudRv0oCXGeFF2OQJM38OBV5iIaYWFlXUuFjPVbQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xp5o56Z42fxoqvBtQ93k2GobCdE6YJkGzJQ5Z5Z6mZDjhKjnPXJ1fqPUNXtrJr/Ns
	 vidJ7/3eeM/KsCiD42sXLOudhZ9tZTkVjth3+1P4kplD/NxzkgZhwVqvLHDMTbBGhl
	 TI3cy4KTiZS4yOTkR/wK0BK3DyHL7wmlevjU1VicQniUOBAiVZv5H1xRLsnvs6Npc4
	 5iLQH0k1U8S58yrUE4ytSIEav8XgqephqMVUAt921in4rtPaGefcP/jgx+RkLY+ENA
	 fh511YqUCklNaWyahvgfz96QcFJYfbWbLdB2LINBAk17fNkNZLKkqcjy5tXOsA32yt
	 TE5d+42RcykYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 510FF523FC;
	Fri, 11 Dec 2026 01:17:53 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 10 Dec 2026 19:17:53 -0600
Subject: [PATCH] nvmet: read the subsystem pointer before dropping
 nvmet_config_sem
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAEBPG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3eyk0nTdHCNTM2NdY+NUIzNj09SkZKNUJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAI7QizZuAAAA
X-Change-ID: 20261210-kbug-l2563-33e2635ebc2e
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796951873; l=1783;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=RCUcusswd6BMtty7zqRJHSvpOuE7JnGXwPTXcyfPq3Q=;
 b=wVtq5w5krlMB53Y32cju1ch6iVXoQk5wRjxJTWLO/i8miYofu9yBmKg85sj5tDCF+3Wx9r2mA
 x2QcPEWIhS1DeP3bO67RzvGmfYpDUAt9jP0DczpJYDJ0flVjbH47k7C
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

nvmet_find_get_subsys() takes a reference on the subsystem, drops
nvmet_config_sem and then returns p->subsys, which reads the
nvmet_subsys_link again. nvmet_port_subsys_drop_link() can free that
link as soon as the semaphore is released, so a host connect racing
with removal of the port's subsystem link reads freed memory. Save the
pointer while the semaphore is held.

Found by a static analysis tool.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/nvme/target/core.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/nvme/target/core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index cc1955bc8c84..068c5b8bc919 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1866,10 +1866,12 @@ static struct nvmet_subsys *nvmet_find_get_subsys(struct nvmet_port *port,
 	list_for_each_entry(p, &port->subsystems, entry) {
 		if (!strncmp(p->subsys->subsysnqn, subsysnqn,
 				NVMF_NQN_SIZE)) {
-			if (!kref_get_unless_zero(&p->subsys->ref))
+			struct nvmet_subsys *subsys = p->subsys;
+
+			if (!kref_get_unless_zero(&subsys->ref))
 				break;
 			up_read(&nvmet_config_sem);
-			return p->subsys;
+			return subsys;
 		}
 	}
 	up_read(&nvmet_config_sem);

---
base-commit: 8a2245e89bc0a3178e90e7aee8b7b2816bf042b1
change-id: 20261210-kbug-l2563-33e2635ebc2e

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


