Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363869;
	b=ras727aJFKbIU/m7aNVx93LA+j6JzLAU+D6czfENc2ariFg3IChhD1iXQ2OD8ms8o+iJ
	 XTZPkkyISZ5uwnPwsfI+IMFLGmDwvWluL2SFuGo9RktBDeN0T29892WbJPMEdlowkMhZ2
	 uWBRD49/Av5ypZ0VhdJi36ZOd1jfVDAUYr3Atz8LotBVTVMkBUO8EuhLAnZCYQGLSNFak
	 QbnsszubReLLwmnIegXuS6w4qoJZ/opCQsJeWYF6lY2VGws3Bchde9VwDtR4UDHNbTlBv
	 Yf+EcOTXp7CwgQ8nWr/l2CG4xtomDCumAkAdbnI+DPKH+iny7KaVAcYp7lsA6XSWdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
	b=ZqS3vw66Wq/jf6PME99Rx9FiUH90oT2joEF1yXC9izDnqxTeEOp7qcfxkYDswRnsxeim
	 KKXFhqClaXtV4s8kieOb14DGIHMhDmHqpjS56zMxl+k1ZXcv7pgJ6Jl0oHGrWvlU7UwqZ
	 sONdGSbaYz4APRPZisfiPvqUhOhQX5EesPli4aqasuuHQXxvbH9zSXevOtULGC7T5/8Fr
	 CsDY3jI9av5DLK9w872a5siHCj5N5MERO4p4Y5YBAp5KxZvvVE5qRsVO9LSlUAB3rI2EY
	 yGFZdfNVudT13TubvkLADPP8uJBYzgIDVmaXZGZXj93j7ZBnTXYBHQZElgqgf5b9jGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0728E606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0728E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4e8cea62795so628559f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363867; x=1797968667; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=RfGZAT8CdyxJ4IgP1cL1WB881gHSHSVlnvkp00lUDonbO1gnW6XBRliq9WVUkqvWd/
         vaWIZyxIywthQghJbg+sZ2jfBuTqaQGqbxF66OHqp9dJ5DluBU/KONNNKUX/K3+3DiRL
         1ztonWvgmx98hrEzPhyKLdUkaHf22hxYqBXIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363867; x=1797968667;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=OXyrSgB+5lTwlMK3It/I+8XIt7uFHvsLaaWdWRK5zuleGu9PHFbnUc6JZSNkm25DnK
         +TPQaVAQFV3k3zFxQmJvOSa2a76IzE1BrV5ca0hQO1d4ELtli1E2GPEz8cAFQLtLxOAx
         TLiiujppyPvlBbDsh2asQ5+TV/PjX5E0lsriORwq4q1cuVpaZXynS7pDZ7njuNtLUoIQ
         47CDUzrrR5lZfMXNgOUII52NqZmLAaJGEmEo9Cay+iB7j912YjICTgg0kylXhC/EX9zT
         UHMnMKq0BbQiieBCQYECmy9wufK0qR+FO+5LSvPwuO2P9Bkqyu2+MKfl3SZ4mTXYKik3
         Ix7g==
X-Forwarded-Encrypted: i=1; AL+hErHJMGkdCEiawTdc+AgKGRJ7unhpRch9XL4KP0HUAoB8+0k8GvGgEqhU0iGrDBQNjme7gv1/xEpaVZ9scHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8gGlyZI2cqzXhmL0rH68sKwwfrqGccJ7gj9NFV5/Annsy7Ze+
	OKWY6QzxeEq3Ryi1jpGHh8VS+XwbLRxbCdaaPhjfXGY3FHo47+xNMJLiN6BzUNHzExY=
X-Gm-Gg: AZFdTZcarKpUAY/WjvHCSu1VyV9vztM/TCVek//eD1fgSSIKtKvERkm+BJxAc6Xe7nx
	WeusnI9xbqZTp6C1OQSeo6llxTJ6hLagfKn5mh9oOvKX+XD7CSTNKmKy+yrutK0lSYWEcdVb+aU
	tkwMAAORcDscGSJm4fjyd91rPq7UkZ1LIa3N9pkPi+L+UeQ2Gz4/8v9syCg5fRfhKnieimPwhSj
	HabypV85MXhO5O4gmPLb0dqwimM36Gv66Uiab6XMiWqHqm1UZGe1lVXi2w8jjnSCS3KDpjn3COd
	Ncz2pg9uE3QL2ZAo4fyA0cc8MSL4vC7KyqR7KJDEM+CeEPxo5Z3hPMimb0Qgty4W2qAe0QTQNEq
	s0WPmeGTJhg+cSgj0aBWDCkaTxovPFv0TcOLOSnbcdvUQfLrkNTZDSg7S8qheUkQWpQSB84F2nR
	Qzr2s69WKqRSemxPmQy95NJ+pJvba4OzR3N6thZzSYq5za39zmfW1R/R2kwhkdfuWeY00rhQeDu
	FDjxnenaSAeN5HBS1dmKsWQ4T/2nzyfLrB8QzIclsF8vk8MysRlPYW/3KOCwDFAU3jmKkW2X91m
	fBNdDuhJ81POT1/WCSZQTl7pgykTU568X1Fdla8Ciz9zgmO1auM43PEszYdnLKEtOkmxoXoAt13
	AW3CvskOSQ+8M6Kfm/dDwz3E7k29UWd+sU/g+FhZwkizbbg/bBtzy87Pbv9J4ecoXhKc7A2SRVD
	w3faZk4PVMoHoI9QHd5sb7g+y5g+YpkxZz2FePr0xJJeS6/+se/1XvXIn3mS0aHDl7SP2RVjjPg
	8hCQc1dLpRgvVVaFTrWdYdCjhKHZzvfEFJCn543Quo=
X-Received: by 2002:a05:6000:4508:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4e905ca94bbmr5203353f8f.22.1797363867320;
        Tue, 15 Dec 2026 11:44:27 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b205sm563228f8f.1.2026.12.15.11.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:26 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:24 +0000
Message-ID: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Say that each target has a console of its own, called netcons_<index>,
and list console_name in the target parameter table as the way to find
the console of a target.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/networking/netconsole.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
index 82b5d169d200..efb1ed6eff40 100644
--- a/Documentation/networking/netconsole.rst
+++ b/Documentation/networking/netconsole.rst
@@ -141,6 +141,7 @@ The interface exposes these parameters of a netconsole target to userspace:
 	transmit_errors       Number of packet send errors      (read-only)
 	ratelimit_interval_ms Rate limit interval, milliseconds (read-write)
 	ratelimit_burst       Messages allowed per interval     (read-write)
+	console_name          Name of this target's console     (read-only)
 	===================== ================================= ============
 
 local_ip is optional: if it is left unset, netconsole derives a source
@@ -148,6 +149,13 @@ address from the egress interface when the target is enabled. Writing any
 value to it, including 0.0.0.0, uses that value verbatim and disables the
 automatic selection.
 
+Each enabled target registers a console of its own, which /proc/consoles
+lists as `netcons_<index>`. The index has nothing to do with the name of the
+target, so read console_name to find the console of a target::
+
+ cat console_name
+ netcons_1
+
 The "enabled" attribute is also used to control whether the parameters of
 a target can be updated or not -- you can modify the parameters of only
 disabled targets (i.e. if "enabled" is 0). The two rate limit parameters
-- 
2.56.1

