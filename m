Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483764;
	b=2bQN1WCq7fx8HjyWEPSrwbHtw1VWHIFTW3IScuKliXYdLJUmz/jI2drplV/xxfJEhZCO
	 /uqzclmbdWk6sdf9/yu72MskgAqOL75cNC1aAgQsHJdqmupB1gHFVzGBu+io+OOxkJaMy
	 /hSgQ5RVIRWygsiQtT6xr5l4Rbj8EeZ6ZsrwfCXotemUz2YUejPsPzVwGWJ4epG1aLoZT
	 lrGBS4w+S226a0TiKbMaa9JO1hkc1JWahOEglUJEg3LN0BSjMIK0ogqTH04Dtl7JE+yQx
	 6JXb1b51zMAam4KoV/Uwps9I7F50YXcS7EsLIQiifAMeqgT22XbHbRRH5pWAW7uyOUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
	b=ZIF5UccebG42LctJpGhrnWQESXqJgEArRLUeZHWKZGvaM5mETMUPXFqoXAarlibAunAW
	 n7hARLHdlfjk4YE67MME7XeCcwFKQMM1rJz8Nu5YjqxLkFjdjpNmcADcFnfRLHi8SeGtB
	 n5FWGXEEO4XuyYewiT0MNv3W8gydqASNZTzXyJSZlHCroivNmX2hsbBrDDDE2x4/jUAal
	 fgxL47VjEXnYGvIqknCGb2glKgSEp0LFUxtFRVlftY5o0A85JvaSfr8LGsl78bYTbdKyL
	 WZSdJu/owi5oyN2hork3oUwLoyJZDqjkyaT0Iz2y2zUm0XHAYu/HK5sHTV0phyNmfPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gek2hNM8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6FD606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gek2hNM8
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so425281c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:02:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483763; cv=none;
        d=google.com; s=arc-20260327;
        b=H13nfoye4buI/MRZ/hHAnS6ysaq4ShbuMkODTBFkSuGxZgHMurJKYLBXnNmoNDrpQg
         pcFRV0jow9WmY4MOKGS28tOx8LQify29A5mu0TwbCFQ53WwCrb81TdmPuk+092/nccJb
         Ye/AQPkT9p6oZClVTP5bjx3D4zfIHL6qxj5fM8eY4GWhJBN2cfjBUcHuDYHyrvYNZvLh
         rUVaKHrzuNHvx49/OZdkOQDGzy56BAsptUCn4ftUBMxnyKKOoMvFbM2BPYTNN1yqG0Bn
         di7zJrBlQlue4egWpx8MozEeWulXEyj9ekncsbZsFnTJ65CWpBO4BeiN1ejyyusT+7nl
         RNig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        fh=Cmgb2mdBqsGVavEBKumdunky5g1bZIzSi6XarADvZUo=;
        b=JsiQ0A0bRSrqFyVqOGz8oahOyFTFp5x9LOmUAl4aXn95CTcmVE5XjRVCSvjpyzlVkO
         QxMkV5S5AyzlRqSpHY/tKn2nNfqpS9+00hSLnlOAyYLZDvyQAGeDA1rWl44Ckrkfqx4R
         I1BVD0vKNviyx2tcU7fTp5z520Rec0n9QhtipHgSBj5BDLw/Jjc7Fevhn8nIPvqqd4EM
         NXmgxFFjfpZVzuMhr0gXboaVm4oRUjhKN/tex1ziRQUDMXNvBstOsx7YmoatdzpGSVq7
         JRLY0/jHEflrFnzWcUQhd0dAj7pp7sRKlGW8i8xOSVinMSem/8yH6KYrT2RyjW2Pg8+w
         LgxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483763; x=1798088563; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        b=Gek2hNM86peBhisK5yU4Gj4obbk6r4Ld1sFoioXrXV5LDoya0+Jn3JoL5m/yH9O5KH
         tzvD5grQDJxp2pMJ8ZvSxktZf4561p+0tGtbOK/6ZNGbox4OoQWH9+uvXloR1m3yrEfe
         R1dfsOlP566KC0UhIm+et30JSCbkLsjI7Q7v1PBZ7/E4YpmRf1jm3j0/NvdIeLP97hVR
         icv4RqHg/gMgKYEZ8n87xm2BOrmOHXn686ep/CrVZgpgu8eeL4tpkmazM9mtjQblUgyW
         x4ygGsmmVpfCgi6bAxvg3m9lZzNyCvkvLZ6PfRbWLqdo6VQptlf6o7Kl2yBJvgYpTd3B
         xBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483763; x=1798088563;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        b=G3LAT2J+75v63+HBoyya8WGIqXSuclF8RAmtN/ZipDo79mBVB/402SWb+stkddAaWo
         rE9ld4mBQNHrw5O8vPq0Ukc54v+pCYKISQ9vD23ED1b1Zy1BdP+vfD28q69YorVjmm8F
         XovEhXveKp/o5WefPwgiJKo2S7g/3+y9fTI+Wk2cW1dAD43X91ZUPXC7cPvi9pG1EF/P
         0R8vQZxflWmzM5mBzs35DAimLdGweOMgL/8V9mOhemimG2rdKSd4kA/yVx3fxtUx5GQ8
         YSjBkBTNKvLI3JjKlrL2VHPcA7k4mh9ewkFzdnS+Qj6S1zAIo/Ec6CsJEHcxjDr7CF0E
         BVyw==
X-Forwarded-Encrypted: i=1; AL+hErFtorshJ92qgF3vhvn/67lncB0VTDXnmH5bvBplro2wCvsQe+KXb0mThnmO7s309M+pdHnNMWGZe6HoFlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVZdtmN/lu1JWOKCAlo7c7P3ApwCUMS6JbUpTPFG3UbkLxJ3fH
	99Mw3o7Mp/fBDiI4YE6uSl8gwkeXKzAwr/sBgUbVuWncv0ZnZchOQ09jAnhiBFBR8bWGy5E/Yg6
	jzqV5m7NhS6iZWJszURGSeUXk9SZk5T+CKJtznZk=
X-Gm-Gg: AZFdTZfIflbR4fErbmNDsSSy9zk7VgSN0DTDGTu8a0nPLQiHncGcsxD0hkly2/593mM
	4uzj9yraKv2wn0UfmZCmGuEa0W6bYLGeown49jXMPbJWQV9e2AIlpzUGyUwdCOQFJfNsfIdVleU
	Yy9dX1mEX59O61wRx/UqdaOTt/o7FqQzctHp3EJsCIu0VdfOm985vlSTqlkkXrxxM4/XI/xJuQs
	ZrYb4ih6ekBAVl4f5lpYtqVOCsdtXB253odtlRQPz5x2/LiNuRglbWv4zOuBJeQG+FPXy4jUcg6
	hvfXFjOq7on9nupLYGUb5johTbcO1IHFIA63AYo/KnTTPSuuQoCOHJeKTXPQ7ihRCbx7RZF7/eX
	I44iI+zKi9xvC+00m5Wx30Y//p46EQakNV5137j9QX+XMHE5wwq+MVPT2m+IQE+Opz5/PXz9c7o
	4vGoPL
X-Received: by 2002:a05:701a:6949:20b0:1b6:deb3:1646 with SMTP id
 a92af1059eb24-1bc038ed3ddmr582776c88.2.1797483763257; Wed, 16 Dec 2026
 21:02:43 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 23:02:42 -0600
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
Date: Wed, 16 Dec 2026 23:02:42 -0600
X-Gm-Features: Aa3M54qm9fR5oDY_2PQZHSLb_Q4McWZeBJlJbpwRZ5bvNKEugmBtqHkw1dOYygg
Message-ID: <CA+TLk-5Oe6+M85qo+eQB1hV66tqQ0UosSujeA+xhoM8XbEBC8g@mail.gmail.com>
Subject: [PATCH net v2] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the old loop ignored the
error while the index kept incrementing.  The command is available to
unprivileged users, so this is a local denial of service on cxgb4
ports.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT), propagate any other error, and return -EMSGSIZE when the
caller's buffer is too small so a truncated list is not reported as
complete.  Do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

v1 compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree
and applied cleanly to net 3caa9b7e43fc and net-next a53bed0517b2 as of
2026-12-14.  v2 changes only the loop body; it was checked with
patch --dry-run against the same file.  No cxgb4 hardware is available
here, so the hang is verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,29 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		if (adap->ethtool_filters->port[pi->port_id].in_use >
+		    info->rule_cnt)
+			return -EMSGSIZE;
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
+			else if (ret != -ENOENT)
+				return ret;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
