Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635182;
	b=UL+PgAxTDhnn0c0IpKzv1R0fb8/tYbo2iO/xwmfNxg/9oUy1jiWRgZw4Iw9G2KRcpS00
	 EfO7AwtMtoprPawFsQNtIUztieOEepTFvzCLMpocxciN3UQA2DxE9BqHsFlTxjrlF2ilE
	 soUFLxLUFAokOvLMbes2cKiPTKt7NruWMlYo/WqI4G/O8kBDI7KO+cl6n9hMQcpa47DCo
	 6KBPi06rnCp068hzpYgVwfY1z/n2j4G8T01/xkROmsxdFHHp5BlYHCGp07DM+6Vb3tgHe
	 VvLg6jJgyxNK64BFAF3SYlgCAHeav2+u5JxvNkJJiFWiW4RPEJ/IHVNjK7IHIHjtwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
	b=XEvEi5BtKeFf4Mejf7oAgJKk+u7xNf25hMSl1SeJlXiXRlsWErF6mUmD0Ewm4LXk25D9
	 EqCylPSwKbvHss0v7PTzpSZLEe41HBswrb8rVRAQjunqniDquIhMUzC1jr1t/xXovdI+w
	 qrlE56pUl7nYtkXOSv1+VqwA3h0d8OdT0pMvvc590frIxdLLCeGoYhuuJKx/TwxW6HZDp
	 GHGN5hH8bYTX/64K66bW5kEWnc+fuibowyuaN3jb2GGznJBYWv4EMruu3KA3F8M5kHzaq
	 nSPS0Hrt74LASuhsyGxe5x2pIay39seqvHys1kyD8mSER4qJnt2o4RZvxtHFSC0QLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHrHOTtI;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15A0606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHrHOTtI
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3bd05d202b8so3819a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635181; x=1799239981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
        b=XHrHOTtIfUxG9xIYcyOoHkgz96tCmY7P+oB9TM3JLQ8njBiwpRa2e5F5puWbSd0w5y
         LiyGZyIkEwESd28YtkvRJOa5464mfRcELljzRFm5Vpz9Gf3yn/I86W8tiEZMuxJYGIzZ
         mBgiXEznHByqdk1+DWsDxmkRgsYK3PiM2q5G0u/32yc8SIwbgO1CrJNFRK9TzhwKTyEP
         VbfRDXKpX97KAt0LtxqtpCnlh/xi54MHZ+ojT06HN9H8w2c0DuFtn7G+xSG9/4OYUhdi
         6HamBo0Wo9ao5SU2thyRukj6Uqs1RrIayz1FahgzVD8wFnfx5iCZifo9F9/u3Lnw5bMp
         yy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635181; x=1799239981;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
        b=1x4YdFAgxIXvCNBm5oqZ4h5qbbcedQ0UDIjTRSFRNEhav9B0kfKlXxQ4hxe4sz8vLf
         Z9ghFMIpg3RNTEghpJe5R2cen9AGEfl2OX930n3MNQXZ/7kJYkBTEMLJOFFFJKMPRlvc
         XkIcix/euUBGKriyRuSvh7kceKm902vVV4tF0XMLnjhMYdiKiWLwR8qtpu54o8B1hg5r
         J8z1aK5jHZMLID09dVq+zxVZkQTNbCN/fFbe1omBqEUy/OoA1KyLU6wTALYvNw+jIv+a
         XPW/suDNIIrIjaTdFJwjeie8NsuzQRbXt6hgw2djPUODKf45R8wfZ1sL7YWEw5jW38Gc
         1YeQ==
X-Forwarded-Encrypted: i=1; AL+hErHHASNUZpcnTlEwtVvPEyMK5Ob+7be7pDCGULOIeKteCEYFpuyGApBGEp6Z1vg6Rup47nBPBWF+SPbAwWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv28zhf+xQ5yMhSjyFA7xvXZ2jc1nhdAn2knmTkGCCZFL3qU0O
	Ltka6V2nLAXhjRLLUJdQY0d5ZkIm6AAF26gcH3YbEB6CvxmH5cgFHDXq
X-Gm-Gg: AZFdTZfFDRa4X+No5tMJ9LXWsS2u4312ypnf5Myl+hom7pN8RAct9h81Dgwdwkh0YeE
	TtwOYdtZUOc1UvnSyf/QivAwCTaB1H2hs041lFhvARiVHIbEA82b9wlpI5dtDQaBuZP4jDhnlqT
	yWFOiU5nJ915aoYm9Qsy4tVLoq2PHTt+7g8W4C9GgVzGfrdeEtyhtxti3MHycn1OvdrplJdNz5O
	vX3NRzG5xY+JTuJvlPwbgd0raG7U9Ckfwricd2be+8dhZx48AHq+Zty25t/iKr/N5Fh2BWX8Go0
	oFafHdyIm1Sq6jFyAsvUCk45xr/X1LrBgVNL/aYOeJJ6gLRUopw9NCCBCyEUahJmPEBATV4lEDd
	sRM44uljdUFt1yxlKfjEocliLgaejYTPxADIl8UaQtHG0qGB63B9H4K3tJWnDtd5bZq/4p4vK78
	QKEsbmD2M4R/IjUuHxYefg9WQztZIbPlv2LwbDGd2YXbYVIJCv1XcMlRzkbVB5xxGFwN7fMIu5O
	cJgaqw723od5LZQYsx7mP6C6FXsTm0+4aOTSzz7TJRT1/O/KByUz+UmGBGr0IiEBTcaGzoC/Mt1
	wfox97wtxHdXfksILAs/0y1AnsmiukX5/U+UJCMe+ZhmNexXLTmgH5mOVBw=
X-Received: by 2002:a17:90b:3c83:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3bbbb48d68bmr21348560a91.11.1798635180983;
        Wed, 30 Dec 2026 04:53:00 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm52510238a91.15.2026.12.30.04.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:53:00 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Wed, 30 Dec 2026 20:52:49 +0800
Message-Id: <20261230125249.4083194-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261229173856.55fd25f2@kernel.org>
References: <20261221112817.585657-1-l1za0.sec@gmail.com> <20261229173856.55fd25f2@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 05:38:56PM -0800, Jakub Kicinski wrote:
> The issue Sashiko complains about looks real / unintentional.
> Can you try to address it or at least explain it away in the commit msg?

Yes, I agree that this is a real inconsistency rather than a false
positive. The serializer change alone leaves match_validate() using the
old type-only test, so a nonzero-code NS/NA key cannot be round-tripped
and the ND/CT_ORIG_TUPLE_IPV6 mask rules disagree with key extraction.

I sent v3 which addresses this in three parts. The serializer and
match_validate() now both use sw_flow_key_is_nd(), so ND is required,
allowed in a mask, and treated as overlapping CT_ORIG_TUPLE_IPV6 only for
code-zero ND keys. An ND mask is now accepted only when both the type and
the code are matched exactly; otherwise a wildcarded code can still let
the mask inspect the ND/ct_orig union for nonzero-code packets. I also
zero-initialize the packet key in ovs_vport_receive() so stale union
bytes cannot be consumed by masked lookup.

I extended the QEMU test to exercise OVS_FLOW_CMD_NEW, GET and DEL
without a UFID. The v3 kernel passed all 12 checks in three fresh boots:
a code-1 flow without ND installs, looks up and deletes; code-1 keys with
ND and ND masks with wildcarded code are rejected; a code-0 NS with ND
still works; and a code-1 key with a CT_ORIG_TUPLE_IPV6 mask is accepted.
The same test against v2 fails the nonzero-code flow installation and CT
original tuple cases, and still accepts the wildcard-code ND mask.

Thanks,
Haocheng, Yihe

pw-bot: cr
