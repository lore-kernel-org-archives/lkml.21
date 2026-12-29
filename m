Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572078;
	b=YCwJCQ9B6J7pPam7rMwcKD2f2ptzoz/Ljp9nomYlnqn9Gs52UUzp1SlZqgeyQoa3NolA
	 2IW8lljO0w7l3Qrt7Qq5pUwpdOcUYCdEj4x566y9BV//w4s2DmsaDbFe8YEcValsOmdye
	 qbwBz6V24cmSl0N4qiNwerXHDMISMeUxOr/zBBNxFNT8yYKGS9hfUIoq5CK+LgJK9ZG+H
	 9GKlWnsJuev8ImkFGCr84Y3xxEEi8degn3PtDcwlOXYe9Y9MLaao605ktAE8K4DRXcBvm
	 mXe0wY3MwwRpmHPf9SxLzVnhVh/69oc+UvvAnZI3xeQFlNUlr0IE9yHWfQLODFAXVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=70r2nDrAQSwxymOEDzi0iRZ0ANecjc9imD7EMgDJ5l4=;
	b=U9H7ti8KsxPslC/eIcWRRIZhKt7Q00MAVuUrk0rw5CI+Etc5oiiq6Qatau/SXe2fKVvg
	 R1/4nFVY6f9kv8Qm2POL+Vo2bUpwX/RWOsCUELZbdG5IuA0JID3ACZIazLY5zQNUTSZBV
	 T1h9+kz7EutRtXlojWeeoJkNhwewVZejF4L6syhSvseV/l1YP2A20t0wEGb16evP2RNQt
	 zUq41OxQMNRN38/PuCjNF5B2GVhE19PPPJHPmOQ1iwm611ku4eaLhhcNK60WiwcSVTdyf
	 UgbepmJ6UfER9XzV342fEDi/nzUJBQ5Yx0GQNGgVwgrUT5trWTv/IqVZRneOlkRBJNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="OBcU/4Xy";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF143606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF143606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OBcU/4Xy
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso2857861a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798572077; x=1799176877; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70r2nDrAQSwxymOEDzi0iRZ0ANecjc9imD7EMgDJ5l4=;
        b=OBcU/4XyJMjvtjVNkcdmZ2wxw8DQOaaQc1K9UybekfkstW9EBZpM+N6NlKTHsjM9ik
         1g4dT/4K547rzAYq1zQt/o4/rbnOMqehzZHd7YopnM2CqW52Gxp8y3onny/MXhfRpSwJ
         DONkZwNJpcPoFsfukSBmL9zqLlpB1sPmp9dzCqsD7IyZGFCBQZqKoAkze9tLZcgPp5i8
         Cel6cMlzhmbXJx6YE4+8LG6/decVYy/DzqNBQ4kKq7b3eQCjpRtX+KE0jLsk//od/WW1
         +wTn4FXkDF/yXz1adHylPTEUzsQReCWMhoXu1klgpdds88W2ugr6AGEPD864ifInDU5m
         SyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572077; x=1799176877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70r2nDrAQSwxymOEDzi0iRZ0ANecjc9imD7EMgDJ5l4=;
        b=MNkJx3I425FvzY3eL11zyg3FYXtxobT+unF+Iw0rY+G2/mdrUKA6o/8HGdQhK0LjrY
         QxBISooOjqtP8Ota09i6rf9tsZ9acMI4jhbOz4T3WV2rFbI14wUzrPs1YkW3xIrsf/N4
         AjkwYaxvz5iTWYtQN60p9rABfkdk6wlk0whIn//nITbRrOWJ1VkQr0n23CqSPfuPhLbn
         2VBisL3Pzde+OlV+Wp/UB94A9SAnMSDln8mh8gTfF/yrBuUcQrLUmKbWod3pv1/HIs7/
         m4c4WpkAjrR7TYTqYsaMYMVNr0vSLEo7VFxnfqvD7GoPeIx06VDhPO31fzHF5eptQWnn
         ePZw==
X-Forwarded-Encrypted: i=1; AL+hErG0U29H1AVvPgltPPUZo5zcC11SnV+xgc77kJWsfefRkbguuuCe9h2k8J57BlLqYKuXEalwtAeuDdeOCW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlAExsV0rPB9oGkDqOYyGANMTssYeLw8mH2GSuAHIsk5IzKskM
	BaCJiSfm/IVbJdMwAY429NGQnmtE+Rc/1h1bkTTwCn+tAESEUeNFMYo1ZJwmoUwkzJmGxOl1MI2
	GHW7wVjG6ZA+lY2CRHBQaLjTuDcF4+BUnSQ==
X-Received: from pfbhm15.prod.google.com ([2002:a05:6a00:670f:b0:898:802d:e5fa])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c52:b0:3b9:a815:81dc with SMTP id 98e67ed59e1d1-3bbbaeb8447mr19242745a91.6.1798572076893;
 Tue, 29 Dec 2026 11:21:16 -0800 (PST)
Date: Tue, 29 Dec 2026 19:21:16 +0000
In-Reply-To: <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
 <20261217225428.2470806-3-rathodpriyank@google.com> <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
Message-ID: <20261229192116.148884-rathodpriyank@google.com>
Subject: Re: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI
 function is unreachable
From: Priyank Rathod <rathodpriyank@google.com>
To: Jacob Moroni <jmoroni@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jake,

Makes sense -- I'll hold off on the pci_unreachable approach until
your idpf/irdma reset series lands, then revisit it on top of that
with a notification from the PCI driver rather than probing config
space in irdma. That also keeps the destroy paths clean and avoids
the dereg_mr page leak.

In the meantime, I'll send the atomic AH creation UAF fix and
patch 1/2 (making rf->reset and sc_dev.vchnl_up plain bools) as
standalone patches since both are independent of the rest.

Thanks,
Priyank
