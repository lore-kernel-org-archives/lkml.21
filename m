Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178240;
	b=z+YhXMJnD+AdYAKN9R3walfg51sPM+1FiDt3vsKz4L7cmP2LmQKt65eNeDF1uYyccJOJ
	 CGEnQAQDaeIDobiarIb7c67X17K+6fZcA1/phTZjRLfaevCViaWsQ3DThl/7AOml4tcrT
	 i9abDWpLPXTpFXL0aFtaGXdhiHOrb+oGlHXPcLDTjwjCGm6uH9Y9OCPpgqaQgEy57qRmV
	 DNGl0XQV4g/PNFisKkB6h75fg2Lkjk0D6EGCEwVltwTozByNRejv7kQ3/LDU43S64l98u
	 BrXnUh8RxkHrDiDdxf8w50N9/qc5yYxIvV1tXHlpYH6wUvzyyB/4o+i3WWTpQZIyp+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
	b=GLRs/QLjbelmKzIoAQmiVgsoHVak7IgF410sR4nOZ0TDsN4kbAPv96uxc4IwZU5b34CT
	 DDSmnPHgMATspjSC5peoGmbSOrWooYzpAdF5UzSrLAfDtpuRcFOybwLtVuDYmPs6UC0u4
	 hFO0A0KI1ux5pAw0RAHg+RAKIOgBJnPG6EaI27ttpAKdzZHfc7bP0ybwHw8DdKEHcxlpF
	 oM/kR8NQkahaHyfBkdRsJsVnXrzPMzfQMQc7+b3MCvikkQWMzSgU4Gh736pERhUulVhJ/
	 Ce/yqpxXpk7HhYWnsrj4d3yKxkrBj3159/iDGPwT8zR2QXjPyWnFspWlW5IejUQNaog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cou8Cahd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAE6606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cou8Cahd
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso6822737eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:57:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798178238; cv=none;
        d=google.com; s=arc-20260327;
        b=FXe8VycnTGQ4JGBqEuSegqZo+UN0WKXOet6uUJy1qCDo2Nyr0hV7UmoLc0dvNiHqX/
         uevpmq9I6fMVbrn55KZp2TqIrGPC0qIBST3XmbIsmU8tbYBATh0Lt/dHrwPGysENPh6I
         kRkcSBxJ0Y6E0oQ/W4yx71Mfwz/Q+B8daTe2wQ/CzCP3Ef2dQdzTrTxn/eGKe1Cgu0kb
         fXRlI9pgY1HWI6ZlYBKRPmIckMrVZOaXtc+tt7FytzNE2g/+4741C5S195Dl5hCKq9wc
         et7yacd6Gu9U2ISqorSpMllA7ztoNJxA3sTQTGLcyaDKywTN8a+bL9ymDPx+KFudes6I
         ahJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
        fh=WKmgFBXeALZkahNGeFJkdAz/kyxU+MOA4gVi9si+jJM=;
        b=AjfWf+FitF//T2PxdvsYNt6Y2JaqIgG9+rn//89picd8TDZKjlrowMGMiGUZumYns5
         JzqG+1tSpCpzEC29LVfdr86tl+U4Yjj+J2Vh1e1R07RAV3qQiYdX/5IYXEODJsSgtxqy
         wHI26b/ijfa6dEMX9zKMlAJNwjiJUuqErRFiExxT04zGay9aCgnARfo5Du70F+aFJ8ha
         n1ysoyYGb8EbAEdFbykG0huP8bI32Os9W6RZkpFp+TkJwwov7RCworqqx7uo6O8eWF2y
         G8yfy/RVOjLpkwp2j/cHVi+nE/u75uBSU53aZKvrZ4iiPZKjJUyO5+Sb/2qtcx/nsZyt
         zgSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798178238; x=1798783038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
        b=Cou8CahdUGJGL3gi/RoO4ZJVplaRyhkm5iLb4+3RVxcKzucKDE6S8zi2uqQ2HZzv5X
         L+bzkrYvT7ASMVZnSxrh8cbDpt2WpgsD3RQhcbuTi17m7ysam9kdievrWWYkRmX7J3f+
         p5c1MepFCEO9xCjlQfrxH0NHejVczxLWixOrTf45O8An3dBsPM5m4ks8H211E5aOXDzf
         G5a4Eyw39a8xxKIFnAm9c+ZW1zGlEVVbmqQ3cDZA94rb57WlGL5U0WdCr1pXyDq/E6d4
         kbP5sHRX+J8XSup54pJA2dty/ImGNamYEDol78JH38bk66M9na6BskwbgXkG5Y92NNMg
         U2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178238; x=1798783038;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
        b=2LN73PsJks1CMf0Xpr2YGx0VXFv/xmEjCQ8Fbqr0X2RlMdRGy20pIJiGdXnl6gVsq7
         wCWjfl6hjW0TODn+5mJQk0wfZkdSu+oY4MLhoPaimlrV4hL69YNll6GkSa+EkatKrMOs
         vOJeiHapbzt1PkEf9EgZxaOK3MuJWQyUfMAsbGe1oQMeQHCP6ZtStx0yo8SWI2beh4fl
         1vTEgAEZnbCsNKG38OACbsItetXLgL+WTBA00HVPmmLTTEK63oYZENvLtqrnWoHdvyw2
         phhbB93O9Wk1SlaUl4AycfQ5Q0gZD6jcyIfp4sc+bKSqD8imn+DqVVtRB35q5l3jxjvw
         c36Q==
X-Forwarded-Encrypted: i=1; AL+hErGwOSLoa3tlm+Zicmr50+YNg9xZV0NEEfkt6jl+AwAwT7o8MvgNgpGyvQzwDa7u5uq4gNGbHT/m9WwksP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlF5UQIJOVW5xxs6BOVw7pInw2Y3ildnF18lpSgVyOhwW6blmp
	vutvjgNAIC8YKnx9iq86wfpVINYSJnnh8o9gIeqNlnac3D6JGpb2X0sV7ZC0qQ7j3O0xhISAWk7
	sA72WPilkfjVSFhA9qcrqnyMwe8WMCuo=
X-Gm-Gg: AZFdTZdQy5wohXaNwFsy8zweDKefrdgf3wC/HSL8bGVilvOhTEyquJiYCoPsEuc01kk
	i0J1+4HL2GCjkNfzKIf3pPLmwhEbjMZNeBq8G8TukDw71vPJma1wkpgtcveaA1RSnfWd2U7zkd7
	3FkQR3ND8Riv/E+U5i4jrB1P4O9iqYEJafcnWM32IB9m5sB3xdD6v73qJ1iWOmV/ckAbkfkI+u3
	nZf+4LyM+5fSoItbRZEO8N+vs5TVbbdV8f1eTIqQ9/eXTOXR4zKEL0Jg8ad/Ttp/dwyj9yImXk6
	3vrrdIgaG5TtWJcAUxV2dPAlaEvrnpb1QCHPe7bEjUNQoqHfm8VV/soNBdLDXOouUbFGn3YpJqx
	gnGypM3B02ct5cTaUGNwh+gd1YW4TMVb07TjmnC+P7QkCkB7Xxc6hmabuwkLVAcUGLWCiuzjpWf
	VPzZqf
X-Received: by 2002:a05:701a:814c:20b0:1b7:89dd:56da with SMTP id
 a92af1059eb24-1c9b8b32aafmr9636915c88.24.1798178238110; Thu, 24 Dec 2026
 21:57:18 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:57:17 -0600
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:57:17 -0600
X-Gm-Features: Aa3M54odTU1quj3gJ2fk-X-2VfhI9l5RBbfu2LVuKgRbvfToygMUrMUGrzruBvw
Message-ID: <CA+TLk-7ct9inR6RE1SGtJcsO23EG1s5uBphzZP36r=trMGr9pA@mail.gmail.com>
Subject: [PATCH net-next v4] net: dsa: mv88e6xxx: size ATU snapshot buffer and
 region by num_macs
To: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Luke Howard <lukeh@padl.com>
Content-Type: text/plain; charset="UTF-8"

From: Luke Howard <lukeh@padl.com>

The ATU devlink region and its snapshot buffer are both sized by the
number of forwarding databases, but the ATU can hold up to
mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Luke Howard <lukeh@padl.com>
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
v4: resend; no code change.  The copy that reached patchwork was
    line-wrapped at 80 columns: long diff lines were split and the
    blank context lines lost their leading space, so it could not
    apply.  Following Andrew's suggestion I sent this revision to
    myself, fetched the delivered copy and ran git apply; it is clean
    against the current net-next devlink.c.  The body is now
    base64-encoded, which survives the round trip byte for byte.

v3: regenerated so the patch survives mail transport intact (the v2 copy
    arrived with the leading space stripped from blank context lines, which
    is why it did not apply). The base blob is still 124f986 and the change
    is byte-identical to v2; there is no code change in this revision.
    Added the discovery/testing information requested by the patchwork bot.

v2: repost of patch 16/17 of the July 2026 series

    https://lists.openwall.net/netdev/2026/07/03/134

    Rebased; no functional change. Reposted with the original author's
    permission.

On discovery and testing (requested by netdev-bot):

 - How found: manual code inspection of the mv88e6xxx devlink region code
   while reviewing the July 2026 series. The fix was written by Luke
   Howard; I helped with the rebase and repost.
 - Triggered: no. I do not have mv88e6xxx hardware to test with, so this is
   a code-level fix. The mismatch is static: the region is created with
   num_databases * sizeof(entry) bytes and the snapshot buffer is allocated
   with the same count, while an ATU database can hold num_macs() entries,
   so a region access beyond the FDB count walks past the allocation.
 - No stack traces or kernel messages to include.

 drivers/net/dsa/mv88e6xxx/devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c
b/drivers/net/dsa/mv88e6xxx/devlink.c
index 124f986..add1811 100644
--- a/drivers/net/dsa/mv88e6xxx/devlink.c
+++ b/drivers/net/dsa/mv88e6xxx/devlink.c
@@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
 	int fid = -1, err = 0, count = 0;

 	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
-			     mv88e6xxx_num_databases(chip));
+			     mv88e6xxx_num_macs(chip));
 	if (!table)
 		return -ENOMEM;

@@ -776,7 +776,7 @@ int mv88e6xxx_setup_devlink_regions_global(struct
dsa_switch *ds)

 		switch (i) {
 		case MV88E6XXX_REGION_ATU:
-			size = mv88e6xxx_num_databases(chip) *
+			size = mv88e6xxx_num_macs(chip) *
 				sizeof(struct mv88e6xxx_devlink_atu_entry);
 			break;
 		case MV88E6XXX_REGION_VTU:
