Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363862;
	b=zKWSGmWYLcdaJIm4e+myIZ//BRdtO15HRNYdvAOoU33dPxJtcK6wItUTbDgE6+MHdhNg
	 CEdTWTvr4StPupQm+pTPTDbzHoek/n2SPmu4tQRl2o4OJSf9tBMfhINS6xzRKArU3BsAE
	 XbOYwlifTEt2Ve6MXkY757pdq57UfCHp7KqGj9A+rckBpmZWX5RRKHndl4tKFWu6AuwEb
	 CduG6XYcprmsFLyIWezBGhIVsQVNusVrQzdMpH78gBV79tPQ63z3tyjKUgi0terpobTTJ
	 DX3biZrVAMeiY9ooJy9ic46qEjtOinibPQYM91Lym7vNdBr3hEBDALwy/1SxhLbntFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
	b=YPeqzDR39yBa4m6gCbYEeK+wOqYd2qE7bq7V+sBcGfjCS1jnxzlzmDYHZJ191CSKYS51
	 jKIypP9yBoxv8nLUEfnY9WKcG8MOo1Uid1B42EAeTQMFb6b/3BhCso8JWT+uF0oY7WDHR
	 xPb+YpU/SfuOBsqk9pMyDF0qP0jJ726q5xnY8bXNokDsVx7+WwrYVrPMwVjRgFeUtPAWc
	 UfQL/gE12TVfBneOU+dVdtsRl6RJJTCnvMPfhhE0YkDmS5YEJbAm3Hdt7jVJTNxLcgOe0
	 UGoJDEMCiDCTwNu/rtP9mqUYgtJUDLyNBhk0qQmKehXBF+/XSSa1GunM223KOqF/Eyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1A7606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so7415645e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363860; x=1797968660; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=dSc9w0ktzbPunTM6LXoicoc+AItVxd1YHTBhABkf+Zx9soDPYeadNQS0/7a9j4o7cX
         qwej7jj/Imiub00rm49gQ+QiQJTduXZavrGOTL90NUiG1t09t+8KTNAq7XzUpZPwzHcl
         YVkqDiMoOmP19bHSJWQvmTtqTu9xz9wGXW0xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363860; x=1797968660;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=IVIJ0D+odYprnsLOvScS5sKAwVsr0RcMBE5gSynXPFk9y9QvxuN0exmFQ2DTtGPFGk
         Si8otnTbgTzzHsjWHtbTYbHD07J1KoMfQC1FptUjxMaRwvAkkK7DSvbsVaaUJjX96HP+
         MA8n3qwcTqPzcnDF4n+71KP5zxDJ58uYUK8mwHZKFAHHci532nTJsCgl9uUkHT8F/Qj8
         il9HZJt5SeLxxtamRU6QlVSU2bWQJQfx0AjBRoBjiyjbPnzes0tDzgXQey7ImrzNa1x5
         zRNAOoPMUMBgp9gvHKNhUdjImR8r2pLJtzdobZDWJIk608kClsVQ0oEiWG3BHEDv3n2y
         oYqA==
X-Forwarded-Encrypted: i=1; AL+hErEGqHy+sRk7J4iQYKCZrjmw1Vtb2qzm6CqMITKSZFHnBDrmkiLM3KlYkrv6uRqvF7dro8/ObnBTJlhDA2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtRrkTjENnV0tOukN4QbWxdySCk4MeX4smToIPSxx9xL37wYAQ
	fIwQNPxf9D6NObEnnu9wETE6bhkDfTegpceKB2CcmVlzuJlicB9XOzNMcfnzMy6d5/M=
X-Gm-Gg: AZFdTZeU8EKVrvlGSP9Hdrp9CQwzctfKytalWvhJ4TTUU4tU3dakt6npObtxPERepoa
	H/eR6QHMYe+0d5LdrNsVrPpzA8G5UQLl7ns1QIXt1T/MHbfN9AVkrLP+FyWT6H6trL8w7crHBoI
	quqcD9VlXYF2Du0ZQbV3CRqf5kWxmXNl7lIZKi8WuxYWe7dlfvHEkOm0MKBApQFYgbeSpkXBMK7
	K5ioHLZIRkZpfyiCUxtu9U1iBbisUsZ2cMgBayFmx2aoXiJ5DD2QbYjt5qBfV04LCjq5eVcywq4
	ZVU5SdJ8zzRrTHPzhxsrTGjRRl5Lk1iY1kMg2NNVarWfum9QChFiO2KiULODAy/UMl1J7svZmNc
	0mi/YDiwt7FVZWF6cgMOj2blShW7CVcPMr86U3TplOMg4oizPWqsMquJ5yL5CmO+zzbaZtf6nsD
	8hSG1Js8wzehAW+T+xcy4DEbjT8DXz1uY/e5QSUeLUGpctAUxj9OqnSTJVW0029XXLOXW5xy+YC
	zThLz07Gyqj2Gjd1aATeNzrS5JVIqcsMvwXSLEYLQgK+eMmzQLRtRK+15AaE07SuuoXcJn6E9p+
	3KwSss1lJZC7Y7+nEQTVt+7d8gOYZyRJeEcwXQk4G7g8KYA7fJNKEz5eRWEFCkTXYpKwB8kBE3p
	9CCFwCD1xX0pKafZgTCcGPspa7sKAoAgMRs6lvCVCOfCZUar5gWX4HrxnLCSDXDg9lKIl24cMe8
	POICtfo/ApMq72mioIr6TZif+Aru/jpgtcHmYFeXZAsMZ2FzkkwkgfoserdlasAEr8K5C/F28B3
	OmlXg7YZ1alUryGOXywwbOJK106oezy1tMYgAQHGdA=
X-Received: by 2002:a05:600c:1c29:b0:4bd:906b:7e12 with SMTP id 5b1f17b1804b1-4bd936b1f01mr348675e9.21.1797363859959;
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm9735505e9.1.2026.12.15.11.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:17 +0000
Message-ID: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 0/4] netconsole: give the console of each target a
 unique name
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

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 leaves the target name out of the console name, as Gustavo
suggested. Every console is called netcons_ and takes its index from an
IDA which all targets share, so the consoles are netcons_0, netcons_1
and so on.

Patch 2 adds a read-only console_name attribute to each target, since
the console of a target can then no longer be guessed from the name of
the target, and patch 3 documents it.

Patch 4 adds a selftest which enables two targets and checks that
/proc/consoles lists the console of each of them once. Breno, this no
longer keeps the names you chose in 0d97bae9abbe, so please do tell me if
you'd rather keep the target name in them.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v3:

- Call every console netcons_ and take its index from an IDA shared by
  all targets, instead of looking for a free index for each console
  name (Gustavo)
- Add console_name to configfs and document it (Gustavo)
- Make the selftest find the console of each target through
  console_name
- Exit the selftest with EXIT_STATUS, since shellcheck warns about
  ksft_pass (Willem)

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v2: https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (4):
  netconsole: give the console of each target a unique name
  netconsole: show the console of a target in configfs
  docs: netconsole: document console_name
  selftests: netconsole: check that targets get distinct console names

 Documentation/networking/netconsole.rst       |  8 +++
 drivers/net/netconsole.c                      | 42 ++++++++++-----
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 4 files changed, 92 insertions(+), 13 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.56.1

