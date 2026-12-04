Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348682;
	b=UoGbCS/MggzPMDi0LI975EYh8dc4CnZErfQGxKAXjihAAU7BfOT0PZj8ubtRZbEr7sbz
	 payZ8J7uzxbPctQaeQrK2Afd2HWAzEkB1bNZFLsAiwlrlwpG/lzNA0ZoNw64znDZD9413
	 5JbZONSOizaQJH9nCH+10zMaO09YVFF5BVWFw4KHOHd9keN+3YwHpBBHvw5fSg8aFCHdd
	 1JhwXvXlQmn5za0yGjTVaebzC1DdOkNxDbr2f15viCAOWmv1908dsa9BQTZZOtTyT7PGZ
	 IKXlzqrGaYSP+79iHB8xh0tuXplTHnZGSHFP7pCE6qgyUNSHzGoTWaiItA3X9rvJ/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
	b=zwOJGLUO+BwHFT0+F29YfUlcNtdibrNJzcTLWLCukLa8VmqXheniVW9xeTCyM5UtpH1S
	 9dMARKxFpLdtE7n+Zo2eHSXZBTryRSkvNIdry1qevJkToalNXkRtW3fAaCJmEMjNFlctT
	 pwQ0yL/p1m4mbbIWm3ikLxR4/ltES7O64nCVspaCH3UFt0ZD1h6R5e9O0ItdwBpEQk6D+
	 C50PRJBMA6oYC6oQpKkCkZis76I7Ufbrt9W/F0ZMkm1Z1WJ3K9VonEQ00p4m9klSjB6do
	 zG7QkjsgBrOnaecfmwbFefcRgwLO4BQsbsWOWdxDgOYdMXM0R2akWhUWVJCqwWMvA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eZH2U/4x";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11399606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11399606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZH2U/4x
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so893538eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348681; x=1796953481; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
        b=eZH2U/4xpxpBrVkj8GbnRTwR8YlIb0Mc+ZZUcIvt09uU8/RnHgdsPWSFM5jAIQk3Jx
         nGfsz/v4JjOo8Nh7l21WGMHUKGgd6otlfLtzZqoY9e9JeUrVxqv9kx6iZt0oPAdfSZss
         X3LcZzyqqOGXymM9JhijQ0ZKLwVFjAp49oGMLFQTEteh8uh/P1eGCnhud7YBjE4bdnHK
         915SWwYd90sY6F35bYEnNyspFMG3oQALpWLkQzCUgulwtoW6Sj1Z+6m98eP5Ohur3xbJ
         PR6Pn78eYSu1VhHmYvLhcbCoQkFEU8oih+UZ4Ild7yffJ5boHh2zKZlZydPF8kZqVq+J
         bnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348681; x=1796953481;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
        b=teT7cOtu8PCIMbfToym9pRZqkGUH/30yZSDBfwXWdPD3qAyB0a0+0tEcESrmIQeBVn
         dRNgWveCOnYkgVeW/oCdYlPACK5XmsBKfEPDNzMk9amP1OzQnJM5o1DWUqLE9d2J67Ch
         kmDUdRXtAk9Zw3qVHsx2DTnTy0F/jmAgqleQPMRsMiCJ2KHUv4RoQaHXBRfQ9i6AxR3q
         1a0BL5nbWPjzYAJqWkR+PqpbeDFDZ+0kFZbIFhx2jYxEZzItgTrDLdGKsBbI8V82uJ+l
         cH29wVwqo5T210flOWirvDbLtpC3hlAQ7qM72vPMtOfTEB3hmebP1R33CaYP5kKe4k77
         UFKg==
X-Forwarded-Encrypted: i=1; AL+hErEKXHf090CYjBcYEyq5J8dMC+xJftJSovBr2Z5lwt8bGyW0tjtubw0AQYBeXnwPvKjNMUFU2HGg7t5tkTM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NMRdYJu+YydoPVbUCfqGjX1JaVu17R9Ss78EysGEfd861uSGr
	DUYvbh+vTtEy5T4QAij6MGRu3fdDS5j95c5C4Rrg1TruwcL7zm7MyLXlOcN7eYyK8190burIQ1G
	AqA==
X-Received: from dyckg8.prod.google.com ([2002:a05:7301:d188:b0:383:15bf:9a20])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8a:b0:386:c724:cc68
 with SMTP id 5a478bee46e88-38751fc4e22mr678780eec.2.1796348680742; Thu, 03
 Dec 2026 17:44:40 -0800 (PST)
Date: Fri,  4 Dec 2026 01:44:14 +0000
In-Reply-To: <179573157826.3135.7446124224703168884@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179573157826.3135.7446124224703168884@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204014414.938480-1-elkin@google.com>
Subject: Re: [PATCH net] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Simon Horman <horms@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, irogers@google.com, 
	stable@vger.kernel.org, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-11-26, netdev-bot+sashiko@kernel.org wrote:
> - [Critical] The patch is incomplete.

Yes Claude (sashiko), you are correct. Gemini confirms this is as a real
pre-existing double-free (since d3e4dfe060cc).

I will respin as a 2-patch [PATCH net v2 0/2] series fixing both the
use-after-free in nfp_ccm_mbox_skb_return() and the double-free in the
timeout path. That way we get rid off two bugs in one hit :).

Thanks,
Elkin

pw-bot: cr
