Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268142;
	b=Ponm1m6Vm08emBVqHmj5ZZWCS32WpsyBm7gKpGP1uRkDLut8mHWCv3aMgDptEeAtPFq5
	 c81vn4AvsGu8JBBpfPzyt2MM+E/hKWx++t2R/3oYWsKeyKEHUqueganhYSPa9LX92KyVc
	 b3JR3gVC0f4bdF5zCM5aueyRaxZmEnn2iBC1yq6XcZNtEqvha8pl1fp37Ek1m6/IkpbqN
	 5SYnTu/wRWYXlkkGckCWEMpGhdPyb7qpu3NX2AmZ2eqEQU84J11Ke+uvtljtHY8qwOjoM
	 Sd+Aje5b6Vze8bZwj6x3dfoR6/oi1O4LZSJOs2u3M4KPjHMy9JAm4X75aanD1C92raQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
	b=dhsyAuzdc1vln2Za/x5ryMXEmCDS49po5RrJh7ryYWfEX0EqxYxhRg3Rr0PJE+oBJyO4
	 ZbysibFIvoyXuxMHmCtKzLrqFkYE9i1YjIDRBNjRrXF9lp4Rm80Kz0bDTxFjkbqwVcmAZ
	 4y5IvndpSSuDJKIO7zgxDAOoZS9lJNs+zzkBrgY36hPQLXJvNaFBD4oCtwJ28urnZl/eX
	 boBJxx78UlHK/LbktOYKPvUmvjNeSb+gT+r1KgHKJfbh47TJ/8KN2+uqmDq7986yWafOv
	 FKGpzZ+FXxdlSxp/98loxY67b4qme7i3cDJ0p3JSJtMxwN8+HwI47oA3aP+kWtwqofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=X5Z4ICIg;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36E9606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=X5Z4ICIg
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso32903065e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1797268140; x=1797872940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
        b=X5Z4ICIgdvbfqNsBNbZ2i3/4GnxjXnudhqSCp0+tIag6ZW8ja5eK0+diYHUhOtpfY5
         FbcPhgNsxf8cEUyMONsEwyxhbooeXRKi4FuviKMFhrba9C2oKBOgH1+0uNTSsRE7oPdA
         g/z6Ziak//uncRsIJE1i3MepzZsCcZupoMvUgudi4dSgqmHoUVzY6XOD5u+vKTkNKvU7
         kF8ea9Bv12op2Uy2mOEyaLqrIKBjPzzcs8a8g8oCVBIr6LHWxufUi+XanX0jiN+4BkpU
         0Dxn58RzK5u0ghrs5GqcmEqPsHb4WE8wZmxn/DUaKfm/whPIcSKQClPWEK6xTP/SKe5y
         eCaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268140; x=1797872940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
        b=fI6OWCag5yTB1mLRJzqpvE4VzyrpCmdqSLKucYWFyjUH+pNncde5zDbwQOoM4Uu0yz
         SH0hZIMPAgUVUcRjFoLe+ZHDByemPJEgo2L8mqsI91oZG+zDSbbVTmtx/aJhTJFh57dj
         YyYMG+xfL8BRHPk58qe5MNVI3BU0xf0NtHBCSUY01WjQiOKibYFAZZuht0MOBHdnpgPn
         S9evhT1oQlUPlbpt2WKuL2XVN7RhWM8zWOv00J4FHgw0nRqt8nKJT1gpCMMfBby1lU7i
         3tk3QddSs15Y9/1GC8zsoy3YmubmVbbRFvEq+SJ7vwYclVzqSInnt03uUpsB2OVT4xV6
         Q+VA==
X-Forwarded-Encrypted: i=1; AL+hErH8cj5IdkPGa3LlQRNyx4b9QaB9fCGDlpOTekXW75VFbf7wNiQWXfFb9TLpHgWdxxDNm86mtH6veiyR1ro=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iQD0EZJWFNwSRHieQhCsV4Zclz5PDzMNvWOcMERU0oMvV61JR
	7oRbM2gesR3mzpk73T2xizo5qLozjreCMX7TPltTu841r0nvgue4WGEWRgJHi/mwa7U=
X-Gm-Gg: AZFdTZdG52hI4tfyBwNJCZEMWnUCTgD4HnMHfslu6vlI1/b76UJ/NV30qPiyDUJGfMp
	DxrREE9B4dfW1+EerT+EiAqWsDxCE30hkt/aXHkX+r0fPL5bkBoOE7arwDu0soytEVLoKPlz8iS
	5T8v2fjtdUVyLBJ4O9zKLgc8mooZTYDfrgqSt1tA+harKJeWCA1fm7elyeQXIgMXp/GA3kNZ6yu
	3UKokYxCH3G/AZPKKSVS5mXAoaVC6McEQWiHuD1lpyXO/3doPnbBwrsxGB2sGnT72AQ6/tBi4hm
	FGQSY3QwA03QfrD80B40GKb0QoId2Pnjpt3fxirHNrjcilfsCgPgKbKqA6xSgXnLKHzU5ppHXxq
	aTR24uyXNteIUnOLKXa6xIbvMKYAQb07mpF2JDh2vie0a/pys5T+n+CwSMEhuLLR/vIry/GSPJa
	g/wmu78mAr5GY4FGNEKr9E5FRQ9t2uzexrKbFNDb8Ym2RiWWXdeZEZ04nIx7OiFtp9vP1IqvXcz
	tDdfRTOWeQUW76FPVMjBTmzVesG1gLOJQ+vWRz0zqeZajv+7WGtbf0qOLvChh3XrY23fJnYH/kL
	LY18ywzdYqfeeQYtV3tsaVFVWdnWEGZOQV2Mc9hJlj635MHLozn/AuJshRm/eoBeYHAY9TH1Ita
	UK2cCj/KPvls=
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bc34d87addmr130331285e9.26.1797268140587;
        Mon, 14 Dec 2026 09:09:00 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm179442485e9.3.2026.12.14.09.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:09:00 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v5 2/2] sctp: drop a pending stream reconf request on peer restart
Date: Mon, 14 Dec 2026 12:08:14 -0500
Message-ID: <20261214170814.1653-1-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <179719337181.3136.17691656860070138149@kernel.org>
References: <20261209191707.3301-1-wbriggs@cellusys.com> <20261209191707.3301-3-wbriggs@cellusys.com> <179719337181.3136.17691656860070138149@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I'm withdrawing this patch.

The review is right, and the commit message claimed more than the
patch does. On the sctp_sf_do_dupcook_b() path nothing purges the
outqueue, so a request that was never transmitted stays on the
control chunk list after the purge. It can still go out later with
its old request sequence number, after the user has been told it
failed and outcnt has been rolled back. The add-streams rollback also
uncounts sent_cnt_removable using the restarted peer's prsctp_capable
instead of the old one, and it can reach the stale stream->out_curr
that the failure path of sctp_process_strreset_resp() already leaves
behind. Fixing those properly needs changes in
sctp_stream_outq_migrate() and sctp_stream_alloc_out() that go beyond
what I set out to fix, so I'm not going to pursue it.

The problem the patch tried to fix is still there, for whoever wants
to look at it. If the peer restarts while one of our stream
reconfiguration requests is waiting for its answer,
sctp_assoc_update() keeps asoc->strreset_chunk and its reconf timer.
The restarted peer has no record of the request, so unless it was the
first request on the association the retransmission is answered with
"Error - Bad Sequence Number", and every later stream reset,
association reset or add-streams request on the association fails the
same way.

v6 will be patch 1 only, "sctp: carry peer capabilities across an
INIT collision", which is the issue I started with. I'll handle the
review comments on it there.

pw-bot: cr

Warren
