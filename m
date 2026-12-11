Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972037;
	b=Fk274SqhqfoAaOrr850/dwnfA5Ah+VbJ4H+pFXl/zZMVjZB7aKQkTyivY6Fal4p3SV//
	 EHpbRr0uVpSZieSMLJk22MlEg/7WkVEVVv+2/SHghnCu39SWbBOkxkfuahzvjuG0j8NFc
	 xYlI2vwF0WcfbbaPSBtDOj6ROcmiBXJRaoowP3XBCpl+AEO1Yre9Tt1OAhxtxjMklETBy
	 ECSq9qI6s5QOSMee8itHjo8jZQd/IB4hoca3o43OmWcl8R1EtGfNW5VPJuO96hKYr6Cjw
	 ZMZF+qAkNRNz+wpcuBFsC/dZhs3pk7Zu7Lc87IgYuzaFRx2kFILjKDt2RsVHwN8hIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
	b=F68SD1ivJmxLeB+14BKwrICa8orkZRLYeUE+tbRvSJDycKeZfEPTyH6EUlTZyIyv8CZc
	 A7XzgEoWOkDRLwH5lNFy8fKk1CUgaliRuunw7GqGGZGCF4PViE0IL8xf2bxRgfPY9cFmo
	 wYiWhEMCNISq68rl8qlXSgjhV51F5oq/pYH46fas7KGTtLINtaiVBNddjm6Vy6fjmkQYa
	 FPmnfHvDlQc+YL/kyz2Fx+sED/XtUblHIjYYACp+p/TOUg5WQxbA7uie/yLsDLON8iog8
	 yWhpFYcTd2n6PyBEYXQi5IQ9eJQQdBN6+8qcaJB6r3O4t/e2GoS+C+kSgOPm1Al8q7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6dIhtM9;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED605606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED605606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6dIhtM9
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so4989245ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972036; x=1797576836; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
        b=j6dIhtM9slYN/uGWDrXE6iL8IZ6G8Wai2T5/6wdhxK3gTdkNlMpxn05rU3p1jM4lz6
         cYZT3byCEkYMZNkim4fyGoINg9TLNeWPdTC+uo6pRLak+Z7dPO3oub7y5Fl9nKp+xdlL
         CR38P7No+0ytHHIzOFyXJtyxPxxdDsgkQW8S258Egs+1u3YcfqABRwx/ka4mrH0eFRrh
         aVsWSc/LHeO8psQAj5H+VQmcwttwIjmfXP997IOVxNZD3RnevDJU59K9HRUcaTKj7xXY
         YAwKZtQimC4uX8+xYxdb9LQa4qyTCUiBx+AmO3YMFx/xqY1R25rkTAqQbkKI0gnOqge2
         ZAfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972036; x=1797576836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
        b=AL7o7yiF+AlD+pv2eqtp1dwBalzE0JGXeQmMW5oJXm8drUF9QMsUvdL20D0ayyhim9
         XPodWsZ2gc0/zocEBtDtq+Q7YvNEv/oYRnYBwWiDOfoLIN248vsw0hv9X5XT+0ER2hl7
         vp1qvWkj74MygaYx9/CzlxPjBuLpGKeWzHwFjnf6U+EIFuxfAXkWyNSoYOC4S3iG7kMe
         dbcWe8tEGk3rV9Mdfy8ZvlMQyB/Z/IMWLSivwsgaXlSYx238xET0+lxkPH3gVlauzhg+
         xiYVrhF0A+RkPH0gpFhhg/svu9rh8VI7pDgsv5dcY/yzSb9khwSw/bzBxw/6CntdaSGR
         0j1Q==
X-Forwarded-Encrypted: i=1; AL+hErHXRPNVlxIwETTJmsQ6x6ial27hX60gNBi3ZKL5cQWSMnXd4oh6ez6+svtC7vgH8p4XM0g6EX/n3tFbC2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSxlm+sUeCahC0Z/isPrJoK5OWbwRgkGT0XyTNdF8BFUsPHEBm
	L3oPY5dN3B6urn/C0y6nBBj9907zmScGt+WwxHWTgDPq7LovVUn0y4tU
X-Gm-Gg: AZFdTZfuD2s6bEd+k3XVxxt5fvYt5QvyCPXldxBRUGZBdh5J+OIBP2ibLI+0l8JFF45
	pSmkau7tqTUEX4byFVngdOmH3z98d1LlWG/hHWfDvw8pRgbxnblUjfedoF1A+atc9IxO3L22cx0
	xi8J37IF8PyEK8ndL5hg9NEWX8tb0+Vohol1O/P+NFjTp1s+31XGyFEvWXDEcoOm218Wl0uW4+l
	FQPQAcsNi+Y2HKjqa6Fk4Jf2Pc3w4tK9Gf4SYdn/oTDHUBS0KlqUyTnDyWpep7EBFrbGU04Rqp+
	SSzwtZlGq+rcJg4w8EPiJyrd45tufRZhxZehxSoHr0KNGpttkB5uc6m9IYChmx9sb2EAbG0P7S9
	dVZBqSTASstl0kuirN5fbPGJGQ1j+nHMUoz4SzuOVIRhEsk80TPI89DgpP5W8BFw47I6+Xq+gwD
	JHckQ0nvZlN1nDJYSu+ZcImyV0JjyWnYTL5NZO6l7O2QvGJA7y2DfFUtQzmGFWD16GwYyRDimbu
	7mqwZ+7W0UNaKH5HZs5LboifMiMEjzXtZcKj/taKD2PXLcuJ5hZvW/CgwVfJrDKuRcE1Sk8OXNh
	o+cL08DL3Vyz0jIPahg8aiTfxggdaxtbcEfhel+CsBbh
X-Received: by 2002:a17:902:ea12:b0:2f4:659:860d with SMTP id d9443c01a7336-2f47b9fb2cdmr19866305ad.22.1796972035914;
        Thu, 10 Dec 2026 22:53:55 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a94fcsm9398185ad.55.2026.12.10.22.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:53:55 -0800 (PST)
Date: Fri, 11 Dec 2026 14:53:49 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: david@kernel.org, muchun.song@linux.dev, osalvador@suse.de, 
	manfred@colorfullife.com, dave@stgolabs.net, nao.horiguchi@gmail.com, hannes@cmpxchg.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Vernon Yang <yanglincheng@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Message-ID: <5c16f4dc-025a-4f09-a978-9a4e7f671d70@gmail.com>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
 <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>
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
In-Reply-To: <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>

On Thu, Dec 10, 2026 at 09:57:02AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 23:07:43 +0800 Vernon Yang <vernon2gm@gmail.com> wrote:
>
> > From: Vernon Yang <yanglincheng@kylinos.cn>
> >
> > Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> > allow shmget() to create invalid shared memory segments:
> >
> > 1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
> >    huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
> >    This creates an unattachable segment backed by a 0-byte inode with
> >    no reserved hugepages while charging ns->shm_tot.
> >
> > 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
> >    loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
> >    SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
> >    succeeds and leaves an inode with a negative i_size.
> >
> > So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
> > newseg(), returning -EINVAL for both.
>
> lgtm, thanks.  afaict these segments simply can't be attached because
> do_mmap() rejects both sizes and creating one needs CAP_IPC_LOCK or
> vm.hugetlb_shm_group.  If that's the worst effect then I don't think
> this needs -stable.  If there's some worse impact, please tell us and
> we'll add that info to the changelog.

Hi Andrew, Muchun,

Thank you for the explanation. I am resending V3[1] to remove cc
-stable, and adding a comment to make the code easier to understand.

[1] https://lore.kernel.org/linux-mm/20261211064748.759170-1-vernon2gm@gmail.com/

--
Cheers,
Vernon
