Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961521;
	b=0lhbNtHJitMI46gPNoMEUtJtOoSoZFv67jlc1DaOVaqw/Thy4qTjG4ZGJIWCVAqX6gld
	 JGXpvZQ/oIFBWyxUmZCSMSMY1GtxWD4xkQvhLp44wnm5eXGBBVhdNRKHTBU8PQfX67v9V
	 pwrFS5JSp69li8Hs/3SIr7TFdEYv1yS8pWg7HWw40QE8m46pP+AJAuq4ImCy5zcXHlOri
	 hMI3QYtS+MBX67OAGPUUiG9jRtuTZAGtuzwMDuYl9xXi8PGijitVOtFU1AKnt8EYQf5F9
	 kTH8BsfF5Wp//tkupGlyb869guo3/T5xnkeQBJoD8io6J3al86yZH0KWw6btevniAKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
	b=pL126/VzjP/578kUT4nY6aySPLC7y2ApTgKy6oEnDuA9y4CJFbSjHMGt/Vat9BkJZtAJ
	 kVGjmDvYPV7sj1KUyDsw6rQPvKJlRkxhlBxA3LQ+eYVLZh8BkRmF2JUPY9ASMNRTC7mV0
	 OMugS2XZPEX9REb9U74TkRN8/iG4iKurm/dUgkxbIQZwhYrveAHQNwMIG4l7f3DbvWGHl
	 Ev01eMHidhSUeeaEge0l30NKZIs1Ve5ATRcyYBB80pGBSbbn1KLgml5YNGQcwTx4HenLm
	 RA4hGlpGWEd6EXiaxv7YK6vz2YbW9QvSS2fyH4I/EVfrmbkD2+3E7RTi2Z7t7L/fDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQr0npFo;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0E4606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQr0npFo
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso273108e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961520; x=1797566320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
        b=DQr0npFoe6qRZqAj3TxCRo35W/WvVCzdlYxzc/oAkFE4qKqXs0iVdfhKfV0H40dwDH
         /rSAxhQXQADrC36VRhoXWZqqTXn1cNYns10zocFkmTNVHavLpgS0EuVVAot1aLa2wjTE
         /3HroKo+8gu+Tn1DnlGiFMy6wbCMhEfj/dpXw22c5o6m40dVqC91NlmcS4JD9EleRjIw
         zVDreWaAHoLCZ8Ycvmou75F+xbQ8s79vTw3VFhlvJIyprXk+JveQUMIV+agZRKbvhUvD
         amtWDdT/kRZRc4QOwItI0brCl0MAzCBJdWKnX8NVCBzT93vJ3TXiuHCqZjlP7ar0AJoo
         NsQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961520; x=1797566320;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
        b=d35VoFGo5Me1g9bJXViI4iHNVIorwWX+cgsC2X/1zZNYT0fZS5XKPXquzaBX2vSxoS
         tkwzQKD82L/Rj/yGPxhuNZ3/GsQbIVaQpQMYa3OpWTntxWCx0abFnbG3PbuwNAKgPqqT
         pGLGHxqOgELauZ7RBfP8Gwm2DaWmKVyyCB96T6Xghh6eAwJEcsF+0i1rYpwMHtcwbTBP
         WB7q8nuvsVZlzSnDVg+Zw4RB6wmBzhZKUKao73rVNvABUhie6ZXNkcqWWOp4udbu1CEp
         9KkYcheX/ypdIqneXMT+w8ba8hB0HBpWaDMkZ0O5hk2ChpHB4fdb4Gg48Ku5HhE0U0zI
         Ndcw==
X-Forwarded-Encrypted: i=1; AL+hErECYZ+jkHil0XNLQuGB96Ge/IjZELmg3fmIW1N8nAdmX/cN94Vhp2uhQ8AsT22nd0Ymq6p18XBcAtnqWzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5z93Og6isvulUrkG2aAEZBqcNOOfy2n1LKN9Ub/eaLB1rSqry
	Uqa3H8nfOT4On1hA5Bn1zfD/epN6mDKi4j5kBxUNtidMxaVn2r4BAXaI
X-Gm-Gg: AZFdTZebWYkg3Xj7cilxKCverxvU9YLlGBsInRSm+pHJelD1ibbVXrQ/7W2v1GcJb/p
	BYLrpGCKb/EEVpO3v5+1te+NY/Z+QnA4H0Z3RA1OGbic8CKAIqDPTywdjAAJ0Sj9vzrm7KBXjky
	LNbDrYgS1gtHrFbO5CEe1r445frd7tBUp4zie8ju0/NUXQ77aV2lX+y3eephdx/UbVjGTDz59Dq
	QyfMsTWK4yb/KK8P7KsUnKzflpMB+r/HOMd6Gi/6E4iXb2gtAYThWVk4RmDXvyJeSsszpyGGy+g
	dJEWLw30gb25e11/1+wGX23WISvI7djAWF7lX4HTqAEGBxXQYOtJFY/DCPPgEUdiigt+nuVnG+e
	tsKM1S49cVezWLhPOynENja2YAb0jUqVI67tPhjOofcU3t0VllWfRSgUopNGCp1Djp/xuwmxIj8
	lYvCmzZ9tuMm0ti9Q3aozlLMK3q/LdFj8XTXTWGy4ZTSgcBqkZxw691UHgrr6cU8rdxysjAzdKu
	lcQ5ZRwhAp6hLjWUMSwCfm181R2gggLyMt8k2ej+xvO2QU1srwMUgafZnjR0gSBUa90n1aV3+Jm
	zjtC063Rr3EhRHFJGv9M9QKV+PiDkUP4parERK5OciS5YPnOSQiRlp51QwTAu/C0qYoD2//3tg=
	=
X-Received: by 2002:a05:6512:a8a:b0:5c1:ac5a:52e6 with SMTP id 2adb3069b0e04-5c505531fbdmr216511e87.24.1796961519571;
        Thu, 10 Dec 2026 19:58:39 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a67e8esm259652e87.84.2026.12.10.19.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:58:39 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/5] ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor
Date: Fri, 11 Dec 2026 06:58:36 +0300
Message-ID: <20261211035837.666965-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179688482676.3148.4895249083648492773@kernel.org>
References: <20261208033824.215908-5-littlesmilingcloud@gmail.com> <179688482676.3148.4895249083648492773@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

> Can the mtu reported back to ip6erspan_tunnel_xmit() be larger than
> what the length check right after this actually accepts?

Yes. I confirmed the mismatch in a VM on net-next d61ae230f2f0 and
on the same base with the full v9 series. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, both kernels had the following
delivery boundaries for inner IPv4 with DF set and inner IPv6.
The sizes below include the full inner IP header.

                         Largest delivered     First dropped
                         Base       v9         Base       v9
  Untagged               1330       1330        1331       1331
  One 802.1Q tag         1326       1326        1327       1327

The base already advertised 1338 for untagged IPv4 and for IPv6
with and without a tag. Retrying at 1338 produced another ICMP
error advertising the same value. Those cases behaved the same
with v9.

For tagged IPv4, the base sent no ICMPv4 Frag Needed. With v9, the
sender received Frag Needed advertising 1338, and retrying at that
size produced another Frag Needed with the same MTU. So the series
does expose the existing accounting error through the newly selected
IPv4 ICMP path. The measured delivery boundaries stayed the same.

The series establishes consistent inner-header validation and
protocol classification, then uses that classification for the
transmit decisions. The PMTU accounting needs its own correction
for the ERSPAN header and VLAN bytes.

I'll address that calculation in a separate follow-up patch. It
will make the PMTU update, the size check and the value returned
to the sender agree on the available inner IP size. Validation
will include retrying at exactly the advertised MTU and checking
that the packet is delivered.

Thanks,
Anton
