Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341658;
	b=SEzx3NTxQ5VBy/Q/XGZxxVdO6qKuNQCaeob+v0DHZ9yqnS8XKoUDd02OAWN2fz4nlpyN
	 85e9BYiT0fWADTT6jg3mkbTIfggf/+lRnMdzUrvPbnmAbfQ3Arr8G3dH+5+4wNjnnL5Cr
	 r1oO65kcSLcOoWjA4AsBhmRbTXUVMNyOx/R5T75lKTa+6ByIe/KrWHsd9fC3/f7o/cLL6
	 w8ViXbEqyHv2TKTB23MCTXvBJ+FbDX6Tni8uJZti+ahSsxFG1xZ0pm0p/zdsPGRlpF6SB
	 dPen9BJDwSJkJM0mt0GIJpV5HO8GVYHodi+UFERO520HzmV+chWivwaLdlxqMU4/gkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341658;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
	b=EB/x7qZBoPNyU6GFqECPEedboSsSylIjexrd1Zrr84vp2r8gTddNHt8E14fSJvK75avv
	 TJofHi1vZylhRRd+7ftZtX+SBmImrfjj4WtPTD6pxlorQ2Tfzsp5M/oJ6sX1dSlPhyLfm
	 lTLY0tqo9cgQb8PKP7StSrTl0KwhuPgCCGlFlCrPHVlVuNlO9pGbLY3vqtMpTeWMs8wkV
	 f5/gMz5qR7c13Lsyo+bbj9J/AIh7QCvSy7WuDpM1WYkxzuLOxiMknAHcM/fQrkhM5M//6
	 evozv2KXI0k6mjYZuNDvfldWr1J0QW4pOEuIXdRFA0IH613ShKjQ4A+GiUsssIb31tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAa+vn2r;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=blfCNus1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEE5606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAa+vn2r;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=blfCNus1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
	b=hAa+vn2rKzqnij2NaCm0d0fnxlB+0vgpCgyyO3Tmusephczj0uGMOfB42pzaeAopcLi/1a
	ovogaPaZtxZ3kaRxRb0EV/msbRSWtXxieKrX1+4Xu/hcsA8+TSt6d72F6hptY1bPx5OBxU
	UGtS8vKjZwhgj8Iam/v43O9rowpJKqg=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-127-c77y3iEhPWKfdc3UlDwc0w-1; Tue, 15 Dec 2026 13:34:14 +0000
X-MC-Unique: c77y3iEhPWKfdc3UlDwc0w-1
X-Mimecast-MFC-AGG-ID: c77y3iEhPWKfdc3UlDwc0w_1797341654
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so231132785a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341654; x=1797946454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
        b=blfCNus1GVgFTVUBZlX8PhUSLJjd4qL8c6zRlQQxMZIBwBGC9zOnenFBRrXhR2Qi3N
         JlEK4g/PqYK2F7Sct/jd1EFi+5AP3cWpv6phiBZnimyM/0o6NgC8RXk4ReJJ586pQWQZ
         DbhuACpC8ftRoF5NKXY3nc1x1FGrLNVwIhzGQoPA63QdVz5xMpY/1asr+5jKV7sGLJ+M
         Y4M+S46pIlffvC4WpuePK01a/z+Z37sd9gwPZw3p/3lfoy+nAGc7Oki9dLVcMD6zpfn+
         2gwNgVhwSVG/v5x2Pfk354yv63z7vJEtwDskrY6Q/w8KiINgHxPQqcAqwWtrWBxylWN2
         Wg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341654; x=1797946454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
        b=BHKkXSyYV6MeuxQm3/hlc4neoYFFzpuoHQrM0/pLfUj9JilQx7ZUT2RLWV/AY7e0U+
         KE2FS2mAi8umCLPWuyvtWiHUkDPpWawuRCa/tjhkMjGLgFG8ASi+qeBbR12JPvwGa1W1
         JoAxxK5TnCpfpwLvzhDF4FyfUPLo2W3j5p2cDMQ9bLo9m7F7Oo2Sgth6q436gcyFHhB2
         pf4MWrRU6KvO6rkXwzlp7SnEjSoDtJsFKhRxmB8IcabNMIzgD9wpRDrJKjqYjKpz1R5Y
         s6YGMzlMhFLkldv98gSm21Ldbwd9s9r+E+F29MvUMPQvemQ9+E0mW2mLwPocmmLqf52f
         mHhg==
X-Forwarded-Encrypted: i=1; AL+hErFyrBKQ4unBsJL0kGBT7YRL9MFjTcUwFlRw3UxZ4tU413IOuh8O9IStdSeJGuFIk8EXtZPKoU9dZ/tJBLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRyeV9DvXDSXsnAoLWzHw/5snpWaMHg/wx/fGpTFV1ifxmwOoz
	WwY6n6Ll5ssZyds+dbAJcf58fgzA12m2THuv+Qbdm/7wBjVQELX5KwpttVkhIUJ6/tdcUJ31vXm
	NtTmemS4F1czaPYFZ6ElOjE/mYgs0NQB+omCovWceMYol4QHWWvH7gc/zTI7j1qxGjg==
X-Gm-Gg: AZFdTZco6F38k1bnwrzYg5zJOa0dJMFgWyns9H4hAtAh5R5Fo//F5kbJilZTPNOLab1
	uAroN8yQrzhKnRCWZvc6U+YQZxxJrEp0CThfG6gX09ZCq72Ghy0Uekr+qLDIEprWK5p/Lwo+0sW
	7AJpmT/pxQZwdx713YIur4YQKZ30YE4gmVEjDwgiFI2+yE6CoHzwXIuuRvp5Ay++I/575KJIUuk
	ZnwGGhxZCtYT1ktR8aOJpbqJHK1OtersWczNhxszVZEu8gHKEIcbDAbQ3v5oKd7gilztAxRNxV1
	I0YuM6hqp7SZhB+z3gLF96Z8hF/JmWbtL+Cv0uvkts3VLoeJXV+rIuid5cFZam3tlRv+ThZ3P0t
	6FW5VaINbS8S8XVFYG6+sX3fkJBHQ8ZaYx1m00jMMbCzWSgN1JLiuo8p34TnAYu7uIpbThSO/Nl
	68yzUbxHqpdbd0DNuNnMO3HYVoLTUu29oHnKvtWkqw4h5lAaw6MACjkEndrmU8BC6v92OmuT0D+
	Ykoe2xdT7dDgchlxslq71YdvZtdWXHzZpPt4NVsLvPndrTtcvIC
X-Received: by 2002:a05:620a:4626:b0:939:f49c:1b30 with SMTP id af79cd13be357-94b002d331fmr1827590485a.13.1797341654252;
        Tue, 15 Dec 2026 05:34:14 -0800 (PST)
X-Received: by 2002:a05:620a:4626:b0:939:f49c:1b30 with SMTP id af79cd13be357-94b002d331fmr1827585685a.13.1797341653862;
        Tue, 15 Dec 2026 05:34:13 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2b4d698sm120074585a.0.2026.12.15.05.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:13 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before skipping them
Date: Tue, 15 Dec 2026 13:34:08 +0000
Message-Id: <20261215133408.3654392-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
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

Hi James,

Thanks for addressing my concern from v2. When the lists don't fit in
a non-split message, setting p to e makes ceph_update_snap_trace()
reject the trace, so the client still fences I/O and closes the MDS
sessions.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Alex
