Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424969;
	b=HD6L3FiFeWqq+r5QpPBurS+9DTWaXHxgEMeyfQNblLzLjAtw9uVxxinRbTv+plSGM56R
	 sgS9TgDKZGXaffpLVeIPijIGvQuNNytBoZ+iawW/D0D2ISPJjTVa2zMzt6nCDb9HNHWvl
	 PWW1x8dNIR3N7alqfusZ4J9gzHNPUhn2sixRlFrP43wzdUGA8bfaxpvXyJ1jp6CPuzcLi
	 W8/NMUL22Hw+kbWGdunUASQS3efzrJjns2DQd9GXrV0QvWo0PFqlwMwCmGx1Ln0yHtl79
	 1NP7bxkMpn9jXB5ATI61nU8DFIN1ozUumKQJ7sf4unOIZzVIzOmUGAJu7LKQ4tcYaJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=fXXKyEVjV2g7gL0nuTfp0xl9t3CTSYLB+5rTYnJJZWo05VmvlgcUnWK5CoZc4YdgltGT
	 E8vPzmJnoclhAi58T7+4Xu8TS9dCUX3r/aLQ1tDbYv44aNDLyeoyyTy+vf8i6zXX3zrti
	 LOLVsPuzEsvt5eXRRQKFkm/QFJvAbpYoWGFtlR3PQANsOrNjI30lXu16CWvyoepBRpwBR
	 YBoL7s0+VlPYW7pCEAxE7hMRLt8uIUcrpqDpMmfAX9mHd9WCTgECqrcd+S9Pbz0FzOoPE
	 D3tP9Yivkah/gXGnZ+aEGrofFqOl1ZjVKXwsuVnNW+4KS0f6U8swcZRHp4XqaHbov/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F46606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796424967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=crHUWgUoz3iEUsVrr20YbwdAkqfhM05SRN5N9wh/LhJFlYkIlOoqbUvFcvoetqGDlVmsVi
	c+KUUxQHGM1tPvo8QXhuCSAyhlxS79xcP87EXBlN22LaJioWCQ9B1951QzWocDZVQo16jV
	tlnb6SF3wQzueo15bf46CyJn9tXOgqU=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-Ya5oAFsRObilMpxjXmsMwg-1; Fri, 4 Dec 2026 22:56:06 +0000
X-MC-Unique: Ya5oAFsRObilMpxjXmsMwg-1
X-Mimecast-MFC-AGG-ID: Ya5oAFsRObilMpxjXmsMwg_1796424965
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so2813320eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424965; cv=none;
        d=google.com; s=arc-20260327;
        b=aC9FvRaypk2AMgrxs3Ffu+GEF1u+uqf6Q+WvhAtAs1L5+X1KoZDwAxj6UZOJaB3ala
         YtP3EIEOwX0l2a1RSZ1ySimJvbXmV3yhehKNIfzSO7sOhphns1KCS8MTslaeJ/WBcQuU
         cARbHHJADv2f5pfzB/FP1PaZKYEdVYwOY8Q53cEnWhMLBJ0OV6jKIX54xeK0SL5q1yXi
         pK7fSaZV3uJZkLNZIIgTOcdTmlnAqg1UG4zMZ2iAK5W57vw1YVBMdyJQYTnnHR+qS/U0
         TxXZVyC++nBVQgNs9q4QFUUSQBiZQRhJftVvQ4s1wX5u7YoKri+lG2rI16dXZmoJElq+
         JaMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        fh=TsoFN1ZFybT3Fl59YEI8aN/ypZpcifchETY3SXeIYIw=;
        b=c1ylzZi6A+9Ni2oSmgKM09fPmSthkEKl8Qh/t478NPOWernFxKE+Ti2yrUZS0G2yUt
         ZNAKHzODL6WjF16AyfIXpjKQKNb63UEOIAsnKZgxizbq1YeztAe1eGz25cPObS4vYig7
         KDOYQA9nOBnq9LrKYbYWz4504nReqBgJIo2EdGudgJMvDvcLF/2JE1/CnctWDAU4M/wq
         jBlB5d6Sok15lpJ54B1uwzwBcc8BVif+1TNlpt9TlbXT2Nhj/atENW4eyRyw4qSb4OGM
         6Qm3+pC6BknUnk9FOtbOExN8TQQBVswGAWuU2nFSKhqeJ21jhMSDKHJ+vvzT+tU88XSI
         PKwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796424965; x=1797029765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=B4OaPL7zLIq0RtiwjbtzM6tQNLm52+GwsVqZQWEIkvzjwQWEinlzzcDQhvBQQw24u4
         NF8QinemSyeZLh+DKEEpzMTsovDNo2LLAcTLeM9gjRutVTn2aPdwMfurjKMD/eHl7Qon
         nE5cf5tTdXsM7a8n7sScUnRTPWscMxgbzxdJ+KwSOxSZNFUCUIQ+A1ui9SHFRxM5lJ6+
         ZzUeamqLN6BoUUwiW0iy4rlxtXXjSkOf78Cpf663IfL6/1XhbkWtOlAMfOpMeD935x2A
         lFxSsT0GIzI5q9v9MGUyFdn+spa/t1H8hCtDglvKSNlQSBilvLmPWtR6RTHfd/gXS5cB
         SdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424965; x=1797029765;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=aaVLCFSlNNLAf09mVen9VpnVEDGp5o45giLniOCCouH+qxPDicApNeUy3gGhVUET7p
         LGaAjxt70SFooSkKET2DchVUQLq3tscTfQo1OrD7sKfe3Bxbkr/gmisGRJsry6IOlrjL
         o7Uj/n1s45kKWUoPeqBqFNVPGc2pX/2XRP13AAUrvHHkwG3q5A4evOVYLTvq67ZAAX84
         EPN7QPmg7xD5z1ue/PTl8VMrz4Gs7alepaiYalIHj9DYXJBEIePevh/NcfpjHFkorK+L
         SX4RBET53oYtZSIjzALU0xyXrMzicYvlDGE1yI7XiZPHoxIjXXy8gbxYZQmCBrZ8wFFR
         adcw==
X-Forwarded-Encrypted: i=1; AL+hErEuPET1dZVGOSquX+GaSFjhXtWD8sGDT0qznABmzUKCltm6V+1r9l74B4jdgQw7TI3x2YwQVlMqzHHhEcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqtMpQ5hLKAdKLf7aKnv0ZuPxazZEcbYmxv/GhsQTzmu2r8oc
	Bwbd9aOZT77Ybj5fdLLwKYk05v5bD+mF5dk/XWWU1YC7KymHHjyRumrWntLy+4pp0a10AKJG/Cp
	eSvPPtnu/5M2Zfe1EtMTekYfVlAPEe6hoH6qJgYMMg9CJiLDUzv/QFcQlYG+wlckSsG5ZtEEakw
	txH8tooQTDOn57OSCQkN0gnuVzUB6QbCRR2rk8TKJA
X-Gm-Gg: AZFdTZc/GOD35m30MU+aBa/1Zll9MrSpgDVb2TAvff+KzynkOmo5sqr3GcMPK0VjUBE
	0kTme71FPLAJ/tfG7XWwCtX3IwHE25ISw7HM8tEClD3OTXK/1QBdaW+EkQSSH1Zx7TOQ0oGTI1J
	/z3XEJ6N7ll24SU3ZtbJH9I+rLa19jgwM7IcgLoh2wyd/LNn6miHvyEX6fIWqPblOvhTYkR73zC
	vut9RdkTGIiQRyqikw=
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id 5a478bee46e88-387521c81c3mr2956458eec.39.1796424964880;
        Fri, 04 Dec 2026 14:56:04 -0800 (PST)
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id
 5a478bee46e88-387521c81c3mr2956426eec.39.1796424964392; Fri, 04 Dec 2026
 14:56:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Walsh <thwalsh@redhat.com>
Date: Fri, 4 Dec 2026 17:55:52 -0500
X-Gm-Features: Aa3M54pdyc_2x0uSmKQVh_2jM5IbgbmJFmQxu-AkKLo7kZntcgljs0c9DhmBlQM
Message-ID: <CAD+aA83UT-jXQ+hS1VjrCd2-VLtfVt8iY8gQ2ZKewqmce2Nq+Q@mail.gmail.com>
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag
 on refragmented packets
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at, bridge@lists.linux.dev, coreteam@netfilter.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, fw@strlen.de, 
	horms@kernel.org, idosch@nvidia.com, Jakub Kicinski <kuba@kernel.org>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, pablo@netfilter.org, 
	phil@nwl.cc, razor@blackwall.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey all,

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and
net.bridge.bridge-nf-filter-vlan-tagged=1 are set, the first returning
fragment was untagged, while subsequent fragments contained an 802.1Q
tag.

Since the IPv4 fragments are forwarded through an untagged bridge port,
they must be transmitted without 802.1Q tags so the destination
namespace can successfully reassemble the packets.

This proposed commit solves that issue and we observed no issues during
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>
