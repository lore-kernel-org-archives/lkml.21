Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647782;
	b=h0Sg8XUds3AFqqRraM16msPGoCD6cFc9eLYJY6bTfX18fjOcijcaBXWEXP90uKj84wFQ
	 AsQmQKyP8OJUnPCgCtPaTFBetwJNOy4Hk9SO5HQjUJ+T63eLGCnBvdwF/RthLayQoEM7l
	 aTxeh099LTE0lpBby2t94LNpMB+AzLKBOgT3rv1ix4L733NeRKcjTmxB8KOL7n2XI8PsF
	 Diqqq0IOO8mygmcVZRKjHQXQqKJ9Bru68EheVJCWwLO0XQJPsBRh6eLMVsQEK1kQaFlT0
	 R0cy3arZDuXkBpUq5Dbq7f0RkGHQMHhfhjX0gzdSkU+Iv7z37u6VMe/tInAF18l6yRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sSwGul6/pHMs1cA2CM3OHPoQNnNgnrfgY/EwYng4MPM=;
	b=sg0XMfX6iwZ1cb50CNw8Xn6JssdEUYng/vuQFRwSd345XdGRuGmj9y8Ozl9SqUUtH0NW
	 i7OJD3tgEWjXfK1nz2JdHz0d+0XvLyoe6Ecd+eENuE4iGLYx4Ttz7O8SPC9cGf4OajQou
	 dXI5PPPC+ZrR6t8wCv4TurDagj5q9p1Z+I0PWo3J4h23Gi8W8jt3pSC+09G0gykkdpE2X
	 gDBaSEF3hjnBNGa6xIJ39lNU6XTW4bxJPMWOF3+42zk8eLVdoayo/onLQArkW7kkqNKaY
	 oIEI1I+E2CGSwwzH2XYlbb5xVFkumXikhbMQAvFp6WHvfCSXHYTkOXNgeTm5Dm+3hzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHohIqIv;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F3F606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F3F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHohIqIv
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd03bf9e9so5413875e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647780; x=1799252580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sSwGul6/pHMs1cA2CM3OHPoQNnNgnrfgY/EwYng4MPM=;
        b=nHohIqIv7/ljfEyW/wyUixOIabjMj6dZaO0zgRasHX0wVBUPnV9fAGPcJ9+CWLyclc
         ipxyS5cldBptLnDNHVm/evw/07VVkOK/O79TLi9bIq2MBCdLkKhdt1kJ8ZXNg0RRc2sF
         TCfm7oKyCj2H660Qqr6JYoJbwrDlmQSw8pQvO0VB6jSBUjo/nE9CKAUz1ohSx3ko6bKZ
         tab4hYLe4ThD994tv12QnX4WeOphEszEV51TT2LKSIVWbHue9tZSd2qUzNFA23tBxpkw
         50VxmKWcjt29XbTiKvqTtXowYR4dfXdQQjcIATwZywISm7A1bSqGWoassqAchJ30nOMg
         78uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647780; x=1799252580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSwGul6/pHMs1cA2CM3OHPoQNnNgnrfgY/EwYng4MPM=;
        b=nR1o3Riy7Li2rRGCOn1bEHMvsUvmKLvvCsC2BfKIOVBEavTQVQsQoJGkGMQGi/K7gN
         WD3wsvZKbYSmgYzMKXPrcLUijXcvSVt4bsAE7qNZdUca+frrPd/BdxEhMoFZ1TP3NM0v
         S8/XTEC0yt3EO2qe9Y5v8GJjrRTE8MDlkeSi+Cmc4fgPzWAoyVWxJ1/Ws3jVY5gwoqVO
         /xcfDqsfr91LdIk8GFVNZS37KvLWGTf66501xTA3VR/5WFOb2ecnZH8JdDM1S8+eJD/T
         ZTymzRs6cv5rrEuD9mj0hos1pl7irplNMxYYVQPz8NwofDMoSalT4QmyWdEeL8IUPO1X
         iJoQ==
X-Forwarded-Encrypted: i=1; AL+hErGKWpuGeQSW9IvHqkbukFNNfWg9omU5HzIFh/hpQiyXMAYyUSPxMIe5zc5wTWuqG7SGD6reAMX6yZ1/rAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ZeTip1soV2wUpmpFWefVHhEAHNsQTjiCSNOpgC9lSU6K8oMM
	EpnHL0XoZBmN6qmqemvGWcrA/480MymtVCgTvWflxGbWIe2nwMpE7Y9f
X-Gm-Gg: AZFdTZeLNHZezude+VHtmN6ulKYA0MArtIdquvtBMKGlThSdDwxFaudkyM+CgfIubXG
	0ptvvqa+lft3ryO0fkb52V7geOxD16mLP6n6OFSOle+DZmxIJxcf9lXWw9DYqstRZ9MtHaS65ov
	TyMmsIHRuT0BUYGYO22QQJloOZhTzRegZmhMZoAIopsKdcLFbtTmBXAIr1gjNZhe5R4Tclej7y/
	el7VQZuLTN+XnwMheeiiog0bVWbOVX+44mzCeL9JxRGDF2GCTkS/f+se5IkzTHKVHcvLvSdbZzm
	5ov7/4YiAexepVOK64ZQNJwcieGAe53lkDUH8DK7VggzUthZ8IaKPRUNg/0imeGxR7QUsemU2XB
	LJ4fr3NLB2ogVn922GrH+dv0COs0bk+VYCz9gXRxxAYFb9cqWbjF4D/uv2XHzEuW2cJZgxDaH1s
	cOztkiLLZj1XBPO0Iu26rUuw74/3Bt2xJl3k3EIOsuE58d8tiqczdN5fcbwXCt825itHmBSITB7
	UrhHuLUwHV5x+Oh/Shiamj7UxqLhlzYX9r9HrjRS9LLAxf3xx4iValrcfXaQcSJ4Se51KoErg+r
	Nk2qGJJwh3bzmeIpUpzNTTYrpfFl98ux99Lf8utQko+hySbsFoNubBgA9X+aXRH/TLE5x55W70e
	VlQYWVtlypW1w22om9/ABPVrDYiQf2V4H300tg+jzCByixAjCLfQ48rE=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr309229875e9.1.1798647780321;
        Wed, 30 Dec 2026 08:23:00 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([151.135.219.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm873809375e9.12.2026.12.30.08.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:23:00 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Tamaki Yanagawa <ty@000ty.net>
Cc: netfilter-devel@vger.kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf v2] netfilter: ipset: don't mask the element in place in mtype_test_cidrs()
Date: Wed, 30 Dec 2026 19:22:57 +0300
Message-ID: <20261230162257.494841-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261018052340.29588-1-ty@000ty.net>
References: <20261018052340.29588-1-ty@000ty.net>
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

Tamaki Yanagawa <ty@000ty.net> wrote:
> Work on a local copy of the element that is reinitialised on every scan
> instead.

This is still marked New in patchwork, and nf and nf-next still have the
bug. v2 no longer applies there: the rhashtable conversion
(d9e64be130e1) kept the in-place masking but changed the code around it,
so all four hunks in ip_set_hash_gen.h fail. It still applies to v7.4.

The IPSET_NET_COUNT == 2 types are affected as well.
mtype_data_reset_elem() only restores ip[1], so ip[0] stays masked
across a retry. Your fix covers that too, only the changelog doesn't
mention it.

I rebased v2 without changing the logic and tested it in QEMU with KASAN
and lockdep, on top of ec4bfec84a86. The test sends packets from an
address that is in no element while a prefix length is added and removed
in a loop.
The set has 22 (inet) or 30 (inet6) prefix lengths, to widen the window.
Wrong matches:

                         unpatched        patched
  hash:net               3064 / 372352    0 / 355200
  hash:net,port           495 / 419200    0 / 458240
  hash:net,iface         5648 / 482432    0 / 616704
  hash:ip,port,net        804 / 489088    0 / 418240
  hash:net,net           2960 / 362304    0 / 354688
  hash:net,port,net       642 / 456000    0 / 403072
  hash:net (inet6)       8595 / 469696    0 / 507520
  hash:net,net (inet6)   5672 / 407360    0 / 502272

The ipset.git testsuite passes on both kernels, with no KASAN or lockdep
reports.

Would you like to send a v3 yourself? If not, I can post the rebase with
your authorship and Signed-off-by kept, and the changelog updated for
the two-net types.

I found this independently in an LLM-assisted review, before I saw your
patch. The rebase and the tests were done with an LLM (Claude) as well.

Thanks,
Yiğit Turan
