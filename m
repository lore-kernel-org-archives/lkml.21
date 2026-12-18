Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616004;
	b=lxlg4otn5PqNPM7szEJQuz/Pwrpn28hokU8B1IS7sme4wVbQK3yEF2Ah13DW0tXdQyhK
	 IxYPR92PtoBuidMQ80PHKCusHSYOOwZ5KHy8uXJ7MiDn6QniafxJzLDUt2EDwfueNIrnX
	 3aWfUl2AzhD3HtiX9mLwj2ihD8jQ7UgsS0/rqVzomqw8qQ8bFAghIFI3bb68ztJ4up3DG
	 WdAlzQaChz4ts3R+3YiG921kUtgVzM8W9qMnN7AxajnTEQFsHqmNmuCIcNz8EqoFCb+bF
	 1eSa4dVrwen9/KNFeuPctNE7GKhYlcpEuXzFU9o497610fKSMG3ajrhfhUKvv19+YiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616004;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
	b=pmgrUgWxxodq5afCyBVWSfYF6Ofm8g43Iosi/3O8ehzQ0CzSxLg6QhLKD7z0BEcqABv1
	 ieBaThTGdIUG32DF6yLnKjjWWT3zCEI7vzbT4qyREczRglTkvLdtjEiMaoElWKGBwGUeI
	 /TRzUR6u4xoEbUYi+UqlgPwAg9NiMQCac5LMiuM5oUsnn9YAZv35kvjqPwLSet/bTle3Q
	 hL4Kn80+eY6FtRjX/jK0MEvc+FPf/ye16jZKFh3nGvSEsdRrUiTKD+cMBcidPg8EOuk5c
	 V062L9IapGNBlPtgTNb+O2pgnmZJ2rz050E+QRMzPdLj4v2NhSrgj2bxaY8McpuvQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CHM9HCGa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G67rwSQL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB192606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB192606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CHM9HCGa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G67rwSQL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
	b=CHM9HCGaMOOeVaqbhZAZ+kxB9VzJ+TVJmbvAYR6wUeZ5rZuev57zv4A7U5AzwrRs1PoZ8e
	z3kJks0DmB2IdH2GcBujlc0rsRi4f75zGYztQGG/OZoyox3Mc423mSHQmTgstVm0t2ctPn
	AD0C3FvzCfTQKfqtl3U6LS/fKBU71yc=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-269-6xcHLVOfPoianRe0MTeqWA-1; Fri, 18 Dec 2026 17:46:41 +0000
X-MC-Unique: 6xcHLVOfPoianRe0MTeqWA-1
X-Mimecast-MFC-AGG-ID: 6xcHLVOfPoianRe0MTeqWA_1797616000
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c56c3bd53d2so69465866b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616000; x=1798220800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
        b=G67rwSQLhtSvew5Je4cfcUX8OxUtFl7AaTgCqcXBA+DybDgEBsxhwVqcX7wogOx6iD
         4F5RB2pIcxGfm6r1jG/ylTs6pyXoWDQv+yh7G0ubuFfspCDQ300WjZCXA412srIS+lUh
         rtWxLLv0W8A3tqT3D5TvUauMmIbNhstDbxCHZq/U7hWI+MNM3nVV1Iw755zFonkLVsYv
         AfTCMLj0cJ7NBH2kA9s90nmFNCp6U9F5f4unYuj3rT5Ty+rJmHn1DYS3Wrs2cAZbRRA3
         zH6BjpgJfj+XrT34C5MhCt7aKl2NvQk9Er+DcZakNywQemkesEC0DiGEaSJ2nHweZ7FE
         khhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616000; x=1798220800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
        b=YRqbKtvsUYNOpiuVK6y6+N1BsvZDVTsjqFGSbfxg0l53i9DmYZew5fe3aNKvx5eYdd
         aS1asn5YKdKXBj7edCSAdIQ5z6Y33GipkUVvOUsPmlJSb7c89NEEltSiezpn8wCZRiaa
         ftVH+MLirRqCUBKNhUzAB79/2xP63T/keniDMHtktx2Q8kOxDzKwytzHVi4JpsQOpI3T
         DYrzEUacO8wusr9EW9FDuo9KfSZSB87xr2PpSWXthRuU96vXwjWIPC0x0PeCNuBmpdWs
         Nd/RuOpcR9yQ8n2Po36TwzS4VvY/03WyyGSWAPJVrRCBzhWtxokGT9SXtSyrtmFuYQ0r
         as+w==
X-Forwarded-Encrypted: i=1; AL+hErEt2CMchn6YBWjY3g/DNqt4WuvoIQSN2yLQfzncldj8vWc4oiCL/XQyc/y/xXnzI6Ni9mxAqPyQw+EJJXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaK0qdlu8yRgFOhHUtG4RNvDKbhcilNx519SaSlQ2dvYxsrryc
	yzCSqtx+bsLwwCeBJU1musGViEJzCQF+nqEu7kNsDsXqm2ShsTDsOFuhpqoeotZrklbG2WeO/gX
	dx5q1PGNYcoAlX8wA3iIyLdI4v2Atb2pGbLcIjq4AoQH0+4BYC90JmNCgZAYmYXcckuixwEwGRA
	==
X-Gm-Gg: AZFdTZee2IyMoGLO4CpvB+CMjswwt7X449s1oC5/Cayck9q1gMRlyT8I8OXHbEa5IIJ
	CkezoZIh1p90Ddub2ezrhn+C35KC/1QiWYlk2FSgx6xWNNeFj8IkbIbbyt4xzjTJphrZtc7lKoj
	nCy7kRkAgp86qoO4xM1V85HmcdVCB9T8YWAtgSDaqlXTf5qOwWG5G/eJXtBB03sSLOm8mz/gyDB
	Y3JjfOC9dt6+LnxSXU6IIKpbb2fk85Xog9EZDllsDz6KXopoLhmEgwHS1oNeKNA21T/vXQTL/RD
	1agElv+b2728flKWrVWdlq98NbemmXNm4Xs0s9XXIaADQFft/QykbG3YddS4+5dwnpc1n/+Qcby
	77gb4GoBeimxdiO42Ct4mf0bOuZeFhwLeAvo2CABaggwLU20eXdX6aIxz2waNP3NMPaQs6x93io
	ZwxruHJ/usyeMAnKa5EefTrk++kPV+3DlWf02GGr+y2l7I1HJeXcfyjjDhPWGstRCX/x5B8FWCB
	tpt9IrC6SNR6aEtqHMiydkQh6Jl6rkA6D62afZysutDVqE3c5qZ2IfesLlMecE=
X-Received: by 2002:a17:907:3d8c:b0:c55:4409:71cc with SMTP id a640c23a62f3a-c56a37010aemr499240366b.24.1797615999803;
        Fri, 18 Dec 2026 09:46:39 -0800 (PST)
X-Received: by 2002:a17:907:3d8c:b0:c55:4409:71cc with SMTP id a640c23a62f3a-c56a37010aemr499238966b.24.1797615999428;
        Fri, 18 Dec 2026 09:46:39 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm57021566b.76.2026.12.18.09.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:46:38 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] libceph: support pg_upmap_primary (the read balancer)
Date: Fri, 18 Dec 2026 17:46:37 +0000
Message-Id: <20261218174637.4045100-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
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

Hi Xiubo,

In 3/5, handle_backoff_unblock() can send a new request that
__submit_request() paused because the map is invalid. The unblock
walks all requests in the range, not just those held by the backoff,
and send_request() clears r_t.paused.

For example, with a PG backoff in place and the pool over quota,
let an unrelated incremental fail, then queue a krbd overwrite with
abort_on_full. If UNBLOCK arrives before the replacement map, the
write can reach the OSD and succeed instead of getting -ENOSPC.
An in-place overwrite need not increase the byte or object count,
so the OSD's pool-full check won't necessarily stop it.

Please skip paused requests in the resend loop after removing the
backoff. The full-map scan will reconsider them once the map is valid.

Thanks,
Alex
