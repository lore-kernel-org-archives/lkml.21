Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363867;
	b=dwJFxKTpTCefaGQFDbkI5AswkM9eWeAVEwHQvvbH6ytMGcVyaxPgimPMkMUHdmZOfYeK
	 gLzs27p3Q/dZo+8lgORFrww3KDqCY28gBHUJ5WKSXO25H+VirxtzTHxwBTo9zYfUIO7NU
	 dqRPBHX2KVT0Do3moquuKfVrwzmOLG/TWRxVjP54N+uwVb37CodLXDcL2elXpxQXXb0VR
	 G/U2S046uC1j8CX38wPPtIAmHFDQPhEXX7HtxDa+NsjX3461qmv1Bffsu2Ufk5EQWwqEf
	 szCxz0nLons9EBca45VO8nfvs6rS7IoRMGEafaNCtCUdwaTdx86WDbeBbBgZCNX3quQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
	b=f47ghWv+JjzfW6v8t3zsDhDcssjh9f4Vonb7kxYrmgroi+OwJ+7A8wyF7qG7caKYzEEO
	 4pfKii9ws0XcsIEH0tgMcClFQCknK9X4NNRX2C2ElecdBc5YQbb9f/xWhPoDVa644hG11
	 uYu+FyF0siNcPM9rqWR7VgQZwhkmyhFjhmqKPV/ISf9FxRfgfeMFhjhgwnJHjsAehf92p
	 fJ1aArglrHi3oii01nDXmMxOFPBlY/jI7UgCIxqYeqHp5Altej9FUPJHZeRUxZU45vw0C
	 SMYmfUl0OLy/EvpkAa2pEcm8E7K4ZHUNRsbHu92/WnZ2+/WDtRq3w/yZNFQ/GMy0qzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04831606A6B3
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04831606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so927065f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363865; x=1797968665; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=Jaov4baoOafg23f1B5dYUNrS8lu2baSuQdXwlz62ZBjvCbFFrXdOdMUnMxR1+Pam9Z
         Jzpy5OwKnyKX+5GYcypEuNjXjJpy/oV8HhYfepZNWQ9gt02y7sribZDErw0VkgkwaFDW
         b38fv4aoIpDmdvlt/exqAd4uSFr+0b79zF8qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363865; x=1797968665;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=knhGsm2ipqIfKpFq2gIP5QswabSSZmVANsou6iHQSwcB9zsRPdWZmg2RGcjENxZnbx
         A6DReRGcIKC4WAW1/3zU53qtZYQTs7dGLdmkY10xkVzlDERKhPUybyidsdHmSOt/F4uX
         Wgx9xtYz1TDeylfZBXaeaNIR2EeQY2MNubhgNxUW6h0d8vws6pBv+LSvlTlhuAUe98Ft
         4g55LUWy5MJnZcxog0NiCohTGRMYJUHOs105E0kYSJhowbsAfSyPC1eC8ErNKtm2fEYV
         zA+TmLaLjSLMuI0x053obzuKz6T+Wrxd1dseqsrg3BVh7UGFWXunnGY6uajszgDOpxcz
         z66w==
X-Forwarded-Encrypted: i=1; AL+hErENcyHlusbSiqbRHrGIOhJrBnfiPgDe1M4xCrwXb4dDLO5WgZtS4niUtepia9Wo+5fgIlhiHBm8RnRu+NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyBD4gRfdcPENz5RdyfreRsm+e67M/OED7xZGikz52/cZjPWi2
	gMzEJNZ9+5Cneyw7mAc7jLelwn6ZEM++2lkhIx1lkz4DOkpMeoZBMzHiTU367xH73MI=
X-Gm-Gg: AZFdTZcxhXcrgNoGwkXyQ/ezY/qk5Z/skY8HWNhlsHf1nOdqdyGqrXjiFy9ICls6RB4
	RpVol5CeFW0bRc+X7JEkZp8HDvglIQzu8QeDwQh/urOl3k/ef1H4vbasGhi/9v+1a1b4rmhPKEi
	yp8FrWQ6og1lgwlNsv8rgb8u8TnA7L8Z/9Fjy96THKxCd+vQq5iDX6OQ+umafui42Ar13wHj1ub
	6rVi645b59cgCYD5zJJzVfLO+D8F43ywphWfquw4GzaCe9wA79yo6hkG3p2KYddDrmRYi/YWXfL
	GOeCHSUoILH+GVIewiPwt7GLSBo4EpG82/IcstCeLrWxJacnOXukJihwoXWkWyNLnfuBG4eNuyA
	HoPJSoeURdHEKuzbP1a4QN7yKd43XViGgM0RstZGWOf0FsHFhSnN/yP/COdDr37SgqPYCY3x2rZ
	8Sn6xnqMiXJavV8Eul7J5ebQaJDqDQqmTpJrVT4NTxAUFVPv7ElmSMPCpFS6xvTFzzpfCjDQh9G
	xphjaYAQ/OB6wxAXcLqYjrMdzEbARp5RegSptHCfDqyYH3ai0YYz2M5shyRTE7kC5zvgEZuZHMD
	0QDbkJN2cGEnxIVnsnWpnVeIHDH4B4jFdWFHJjTowVbUJ0aWK+U7cV8+2JdLl3SJvuMtiGwBkOG
	1oJSc6KpsEG8BUhDdLDemc8gWH2AiVzCnUS/o+Zc1mhJD+txsigPkF6/+WimgIR/kacXIsRMFKZ
	SDplbaDEq6NUfN/77VRCcUnUPKF5Z1DW979U1tJ+AaFz90Pp79lziCIfLq74vYn5eSzjqgx5HE2
	1ZDUMm8ACqLEtNEEtbOg8OSoDeQbznqaWlPB+uZMNeZlQ==
X-Received: by 2002:a05:6000:612:b0:4ea:2b86:794 with SMTP id ffacd0b85a97d-4ea5e7a2820mr589405f8f.53.1797363865383;
        Tue, 15 Dec 2026 11:44:25 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm594030f8f.19.2026.12.15.11.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:24 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:22 +0000
Message-ID: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 2/4] netconsole: show the console of a target in
 configfs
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

The console of a target is called netcons_<index>. One needs to know the
index to find the target in /proc/consoles, or to set the loglevel of
its console once the per-console loglevel series [0] gives each console
a directory in /sys/class/console.

Let's a read-only console_name attribute to each target, which shows the
name as /proc/consoles does:

    # cat /sys/kernel/config/netconsole/target_beta/console_name
    netcons_1

The name is chosen when the target is created and stays the same for
as long as the target exists, so it can be read before the target is
enabled.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 54b70ff256c6..d208c6dd47d5 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -1011,6 +1011,13 @@ static ssize_t transmit_errors_show(struct config_item *item, char *buf)
 	return sysfs_emit(buf, "%llu\n", xmit_drop_count + enomem_count);
 }
 
+static ssize_t console_name_show(struct config_item *item, char *buf)
+{
+	struct console *con = &to_target(item)->console;
+
+	return sysfs_emit(buf, "%s%d\n", con->name, con->index);
+}
+
 static ssize_t ratelimit_interval_ms_show(struct config_item *item, char *buf)
 {
 	struct netconsole_target *nt = to_target(item);
@@ -1796,6 +1803,7 @@ CONFIGFS_ATTR(, release);
 CONFIGFS_ATTR_RO(, transmit_errors);
 CONFIGFS_ATTR(, ratelimit_interval_ms);
 CONFIGFS_ATTR(, ratelimit_burst);
+CONFIGFS_ATTR_RO(, console_name);
 
 static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_enabled,
@@ -1811,6 +1819,7 @@ static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_transmit_errors,
 	&attr_ratelimit_interval_ms,
 	&attr_ratelimit_burst,
+	&attr_console_name,
 	NULL,
 };
 
-- 
2.56.1

