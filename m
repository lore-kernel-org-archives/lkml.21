Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419164;
	b=DeBHgHsoqFERie7ORDmz4gMOvkn/b+o7kLW7so1QICjm9si+SsFDbzh7QeQjwlKx1wPX
	 M8rGXv5cpL6gNgaIlnIAY02Agkw/Bfn+oeUkkZQ6BDe4VRwq/JuEgQsHNMqMaq9fwNcVo
	 Tc6pOtX128+Mq4gNWKCbv8KDgcz/zSu1djI5lTlM0L8Qrh0CkqYfELMQZFCL3gVsqDJ4+
	 bMfXsNhOzaC8ortnZdTJJfmeqgM6qu715YtXO0rvvDkskOk9qNk5CzjrEP2kW2vN+1THK
	 xnnsja34YE6iGcXngxFErfq+xMhzY8xIRm6EyZXr6fybiiHC2hSd6teqvOV2JmbvZ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419164;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=o5HWk4TZefPtEgeDlXx2v9IUFfLo0iDjUbCburYYnS0=;
	b=t+j8uHSO0crM6zZgnN4CDv6IIttLxg2vSSY6q0vWJQ+KlxdhwXJrH8uOg007Mt+7lxMW
	 Gm28AmJLhPk15FoA0ZcgmqI2F0D8XOBMoVl1dBC9mAjjbaV2XtHtEnKnfiJtyiJnHt8WY
	 n8kdBni/zszp/bbiRk7O3EEuQCxSN8tzpJVGh6IqlSCJhu0UunRQp9jeoa5vd7+oOCTIe
	 jbz+YYns4sIHBFq3w3JCkJUZv/iPCUAilRj5RaW3XemJ10UXqrf94k2mDIHT/GGfs92Dj
	 EylBCsNwgDRjr0NXhUTdqkiC31QnFVJMMaoaUIlPqMk8+ZmyU/6ukYnPWLrxbf1HT8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lqxltnqS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OmGc4wte;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062B8606A32F;
	Fri,  4 Dec 2026 21:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lqxltnqS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OmGc4wte
Date: Fri, 04 Dec 2026 21:19:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796419160;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o5HWk4TZefPtEgeDlXx2v9IUFfLo0iDjUbCburYYnS0=;
	b=lqxltnqSMsEU9ros4cNhhqnOOilqixqRaPV5pjKx98TwJQBLEW+OqTJbLJhDaoKLSUdnx/
	LuZfqf6ucQrYxhHi3Y8OccL4ZH210Hnpl3Zhhk5aQv/S/fJwWPbz/30wFjqudmDApcfXuG
	d4hT+9XFmodYI9cw7H93PXpSfuMj9sGwVgI0LL7p9GICKHanN/yYo33R1IMOykg5/oBXHv
	UjaszbZCbuen8Eh7YALta0p4TQoUKXJT6SlK5cCFjgzc7MY5/qudvmidI1Kb/QP6FVFi3A
	7CphbdE6RHhLSZ2Q+qkAbzX9KHdayNS2lxUeak3WBl+3cHxJ/kjGKdi9JDhU5A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796419160;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o5HWk4TZefPtEgeDlXx2v9IUFfLo0iDjUbCburYYnS0=;
	b=OmGc4wte3eJXA6RTvHQjOjcI1wvhpWFg2y7pwgRUQJgtuYJFxYfqx9gFeoqtA/sWYlh5/X
	KZBCWLj7rKfFUQDg==
From: "tip-bot2 for Marco Crivellari" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/nohz] Documentation: no_hz: Add tick stop in polling idle
Cc: Marco Crivellari <marco.crivellari@suse.com>,
 Thomas Gleixner <tglx@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Frederic Weisbecker <frederic@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261112163813.524336-6-marco.crivellari@suse.com>
References: <20261112163813.524336-6-marco.crivellari@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641915890.2082270.10634958198517758557.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/nohz branch of tip:

Commit-ID:     d878cb9a8d623728ae575b5f269b3d754eed3624
Gitweb:        https://git.kernel.org/tip/d878cb9a8d623728ae575b5f269b3d754ee=
d3624
Author:        Marco Crivellari <marco.crivellari@suse.com>
AuthorDate:    Thu, 12 Nov 2026 17:38:13 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 22:12:44 +01:00

Documentation: no_hz: Add tick stop in polling idle

On nohz_full CPUs the scheduling-clock tick is stopped while polling.
Update the documentation accordingly.

Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Aaron Tomlin <atomlin@atomlin.com>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Link: https://patch.msgid.link/20261112163813.524336-6-marco.crivellari@suse.=
com
---
 Documentation/timers/no_hz.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/timers/no_hz.rst b/Documentation/timers/no_hz.rst
index 4006cab..86cea04 100644
--- a/Documentation/timers/no_hz.rst
+++ b/Documentation/timers/no_hz.rst
@@ -246,6 +246,8 @@ Known Issues
 		be even worse than that of dyntick-idle.  Furthermore,
 		this parameter effectively disables Turbo Mode on Intel
 		CPUs, which can significantly reduce maximum performance.
+		Note also that on nohz_full CPUs the scheduling-clock tick
+		is stopped while polling, as in the other idle states.
=20
 *	Adaptive-ticks slows user/kernel transitions slightly.
 	This is not expected to be a problem for computationally intensive
