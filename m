Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843692;
	b=Sywy7AsA+uxL6EgEUhCQvdSzif7uxIicQaASCVudAEe/qUMhH6y68ZpRxLFySBGbDWG9
	 APjXlkXZyBnKuO7FoGIY8T9ORlUrP/LWriRzrTMmBhVoWS9iBNujCNrqj2suovxQMChM1
	 4TuEEtNY4S7YYA0Fd8Nb75Nn15mtlvdPFRFmvNLLl4pxbFmd/vBbFb8zmEPuVwBsS1Spo
	 C+NNn+kh9X+v5nGvLuFOaTfE0Ht3pe2IICjeXuVNWnteaxrjS2S9nwaSdtxIfL3fqEVEp
	 WSfqSSBXKBA8Tkowp9h+X9YqdRMB6kBc8yj/rChWL3RoK53b5XJ3+0AfMiefz0/qxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
	b=MUp7cc1MOOjJeJvX+LIXuw1YnqhDonqcVIxzQPZmOVAifqQezK/xCe0J0F0X/56N6rqI
	 UGs/OhcVo40rVhUXMd44jJZF5mWH/CiL01ARizjRAddzE5VbHUq7mLjg6Rd7ZD5hPeChH
	 n1bYNb0XazioC2y/EdnPTpnG1ooJGKQ1/nAwBXJ3OdjAQWnxp0x9FfZ24myA/XvSPA9oq
	 iznDLsI3cMLCkEqm0LH0sUqezlIuKgaq+QYrUXHDF4UXGwJPHsx1pwa1/q+zLjqZP/fEt
	 VWDMCEbQzZRFY3oSC44m+LwEMRrxy06kEKNc9nm/xaKKEusWwR/dU4z6Xw6DwcU+uFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2FyriM;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD38606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD38606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2FyriM
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b271e573adso1721776b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843691; x=1798448491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
        b=vG2FyriM+CryYP/KpdKf/gOS33bJSe18+A3kMwZ6R/p9b73JjIttPFYVvfiRFCLDR/
         nvvCq/PWR+IcPDxiZ71MI3NScijNqZKTMFJ8Sg5wV8Cqn4GiTPj9ZBeirW2Vi+OIyykD
         ofCvbdrohIdlBFvKsuFFo7qVpaov0TLQYP9FFCBHNqOgVC7vQHQ4/2amUPh+yPOz8i8E
         NWW6ua35Aj5Lk60Ss8rHyzQNsoJCQfQhu/2XL4EIV42qXOOj+2V75OCUEOWNRgSA+xJ4
         nIkgdjmq6YG3vO7Gr0OqNMme2j4HMopmYmdzfM5fD6KXg7D6XONPj9f9dB1hcSBeXUUg
         rGJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843691; x=1798448491;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
        b=bdw5JOoRL0WIE4RLynSlmXabIIHIBtdpXexqYZxffFbXiB3I7EopZfLz/kW4UPKVFo
         tqxS3xDtcJC+1bSnWMazkeiTM2PE6Wz21g0T3odW5ICMnqMzv3W7pHdd3RcnzyybZ7p3
         v7POzTl4W4soQXwiV4vYPHAeSGW2jiMW2MwgdNaEEOrAdEMjXypHvSme9dTF5iQ3XMdk
         ClWqlzefxX3lxMQmCmdGhONBewFiFSq2GDTM1Q3nFy/gnLuI4yT681D3UHEanJAkq0gc
         ct9aEm95pemca/xG/GzPBkfrvRsm5y5MGJzwUb1AcjRuxxFM74fLlE/xAC33K+EvZ2uZ
         PsZw==
X-Forwarded-Encrypted: i=1; AL+hErH0C/n/BzAH+Fx1atBJKp0zrVhaiS65HOx/ToOJITAQn6S3YhQ+N1a5C0u6Zkr54Mkm0FdOviLZCZptyR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Yibi/xBJb7BwFNlYtNNN6LBNujoMyvVn+LCH48kgrTJbV/5U
	vnW3NLJrtsAsZ5irTn1KbHNHbgbH2B+oCks/q2aT3IYkh+NYRPVQsj3B
X-Gm-Gg: AZFdTZd8INBCjmSRn04uc5gC1crRDMSx6csWsbvrz63NI1QudZYtU+YUTn2y0zMKujn
	ULdUd4WTGhaq842rrRzgXFBOTHIh/SFByxRm8mxnPdcrfWWv5zAu+0O21yOJVYwlhbNct9eP6EI
	27s/HaUufnG5tMCI1j7VYsaYeuz6fyhaJPhrO7phLHII83YbK6qLCB68s6URXjLMQB61do1iZ3m
	+j+w29FvSU2u5XdaSxv+BeguvWpfbwxyymlsyrM+Ls2YX52qRU0DiCl4Z3o6mFVAGWI8b06n+1J
	4u4T8tzbiGEStTgNwWoXRfkTcyUz78Bbu8bas76eSh3CWFWKgmQD0l52Cmpsmb9p0LnnOiabEwr
	EkN7IhxIWySFFs3+SNWvXBzzSSba/zD3PRz4w2CldgoJK2IPE18QBy/8onqO5lWCdU2ZH4hQmwN
	dv05gGuZdrCj3M6fG11SuEtYhwdpY4tQVI/m/J5CInYgzZh7loubpfNf1Aq6U0j+6NTe0Z+LG4m
	I6wK8AlK4LJt0ilpDxW7FNSB6oBxDSqkeaDVO16kdCB8EBPnzeUUskm5eGMXwZ/mFm6y1Ggdb1x
	rPjlvhHhaDop041zaQPZyI/aHh6ekRM+SxkMwcCVNFcm3Q7Z+q4l
X-Received: by 2002:a05:6a00:348b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f246d27349mr4487795b3a.13.1797843691314;
        Mon, 21 Dec 2026 01:01:31 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm4878450b3a.40.2026.12.21.01.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:31 -0800 (PST)
Message-ID: <3d7ab3d4-8ca3-4c9b-9187-9e9c6e368731@gmail.com>
Date: Mon, 21 Dec 2026 18:01:23 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 3/4] vxlan: vnifilter: reject IPv6 group when
 CONFIG_IPV6 is disabled
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

When CONFIG_IPV6 is disabled, vxlan_process_vni_filter() accepts
VXLAN_VNIFILTER_ENTRY_GROUP6 without checking CONFIG_IPV6 and writes
only to group.sin6.sin6_addr, leaving group.sin.sin_addr.s_addr
uninitialized on the stack. Downstream helpers such as
vxlan_addr_multicast() and vxlan_nla_put_addr() then read those
uninitialized bytes as an IPv4 address.

Zero-initialize group unconditionally and reject
VXLAN_VNIFILTER_ENTRY_GROUP6 with -EPFNOSUPPORT when CONFIG_IPV6 is
disabled, matching vxlan_nl2conf().

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_vnifilter.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
index 124ba47758e9..7414947a641d 100644
--- a/drivers/net/vxlan/vxlan_vnifilter.c
+++ b/drivers/net/vxlan/vxlan_vnifilter.c
@@ -970,16 +970,21 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
 		return -EINVAL;
 	}

+	memset(&group, 0, sizeof(group));
 	if (vattrs[VXLAN_VNIFILTER_ENTRY_GROUP]) {
 		group.sin.sin_addr.s_addr =
 			nla_get_in_addr(vattrs[VXLAN_VNIFILTER_ENTRY_GROUP]);
 		group.sa.sa_family = AF_INET;
 	} else if (vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6]) {
+		if (!IS_ENABLED(CONFIG_IPV6)) {
+			NL_SET_ERR_MSG_ATTR(extack,
+					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
+					    "IPv6 support not enabled in the kernel");
+			return -EPFNOSUPPORT;
+		}
 		group.sin6.sin6_addr =
 			nla_get_in6_addr(vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6]);
 		group.sa.sa_family = AF_INET6;
-	} else {
-		memset(&group, 0, sizeof(group));
 	}

 	cfg = rtnl_dereference(vxlan->cfg);
