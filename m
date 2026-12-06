Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522764;
	b=s+/JGkmnyhy3r3phu53kFBM/jsz9YrmNzWduCh2c7aAEPU/rFxW8yxQY9yDo/Cc5In9O
	 mTpTsGZPBc4nRy4CCp0pNKt5yvSi7rap/x2XtNZiKjeCxlgvmWfvxa+blFVNApwkQLwKa
	 AkRra81ldj2f6rCEuqRp9yXgpcrIxXu7yI8Uv2GZ3Jsb0wW/hNClnxaGPQp4/iovlBXzm
	 RviSt5yGyVPT+PtZ+ZwjPLEUXpin1J5FJXjpMK8hDKA4DDpgjaCgWfa2LK0L4b0Wb5ugE
	 dO4sMvCkytGpbleNMl1hYy3OVJNddzDiJ837pIlXguT7HXkERYkRjXSzSxbVw+8ivjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=J5vfUG+EGhV4cT2XUBNEDW3S/PFmHbRgnZIzJH8N8Fo=;
	b=IW7jUtJMknIMbqAmYh6AZVoYqfANFm3IM853LaZwazMFzOMh18qcOAsQYfeQaq001FCi
	 5m2FGAWC4SDtrYQaSNNwQKaxyUZPdgNQ+V/l0ovgylKOldiS1pyJxNjhqTMknnKgGojqx
	 wCAmX3iycEYHt8SBm/Fkrx/fbfnZMmWiwVWO4eot7ONwVip7kGOtrorrFFeElZPDuI4+V
	 S8OflBxmkfQPE5i0eKqzk8bweFT0GS2yCOxDvlxwb+Pf1wJMhgvOnEwBLN7gEeZe4RGqf
	 myZ6HX73eK99iHjh9VuNDT28qhIyrBLVcI5zKou5J6TKrkseFdMpkX0Ro6CWoT0TrCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NHW3c1Jm;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51347606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51347606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NHW3c1Jm
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so33385ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796522764; x=1797127564; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5vfUG+EGhV4cT2XUBNEDW3S/PFmHbRgnZIzJH8N8Fo=;
        b=NHW3c1JmfnjRBR96RDN5XFtrq/CZDs9/snbhKjS1iEKbiR+zo9HRMq2grqha9L9SVm
         doJolUn3uoTO9LYmlaNUdPhwsSNkUFpNRv/F64Jn8lYXbRyP188HwxLzZ0kmTcuMXo4k
         wxXRURlp2AzBELaxa4oTOcjihylSMBFaHFKougpqF854ICSaPgEyMv5E/3UmrrZa3f6U
         V0KyiYyuaSoBvYEeu7B6X9nYnImPansMlu9dqNpPrAghgQVcNMRrOgyEqfl030xLmx0Y
         K8PK1PkSSf8L7m4G495H77jmUGZrfo9BjUWjGXX+ZHKWn5PbbAmXDpsh1l793Lsl/1Bh
         LZlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522764; x=1797127564;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5vfUG+EGhV4cT2XUBNEDW3S/PFmHbRgnZIzJH8N8Fo=;
        b=i+grD924pCp1gHvFe8Q6/8d0vvVPxtPK46pi87t7Ib/V5PJ2zdHMm/0RffT7yaKTSD
         88v4NuaJziWxDImR7yIJtZIgA/NMZ0UDi2p+K3HJmH6YpSJWOAeNousp4mZBtILDtfuM
         0OW1Fld9amwsrU/l+ZR05qBQ3UkaDp+s9QtjMV2srJUcb5QwvrjpzHvjG6v/2jWehqni
         GBEMVgsFEBP1jjGMl/EUqbyGWjfxeGTtyVdwJpGxQvB9izmUgJYSj2d/iWkEfYHF36qM
         5P9CZa8sE54sP0Wzq02sMylAs+6i0TPNIXtt2KsiTY1uGLQvl33dCFnd9PqNNaYamSH+
         2V5w==
X-Forwarded-Encrypted: i=1; AL+hErF7yURF8QwaXrPijqf/tBlwEs9pWiw7eQSCWA/SvBwjmse7rimbbDhcNdq9szwXoQh87HVhaRLJNR1yx2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGECRPQ2oAy9d7OB24Kl2jmh9PZi9Bhd+IBDahFKgouY+a3jezt
	yqb85TZ6upocAdaobkZYmEq7VtE99nfANEDttks/ZMrgtX2d385MZGIfg2LYL6v0/g==
X-Gm-Gg: AZFdTZeJWR4W6ReQjgaVrRkeYzG6eRcrTwfQqLrdFIhSXD65EMcaWgA5jPw2xGgcdnw
	qqfgbQsskg/KUbWLMyIEaU7WZRI6ILZLEMCmF5/AccnYA3JXTXgvZFdi0iXHGSz1f7ZGZcnliZZ
	Q+aDnvbhjWn5D4Dc/tNNOOEyYaitpoe8uDc4vogdfFcWABV6qwH4Vpf3r/mkxSmx0PSzkJF6BIo
	6ntonqUfXOnEe9bVTcVEoF9uxhgMauMmaanl27dVzJ0ycsSprd5bLXocvTfZoR3XdVxbjZXdT7Y
	LMNltkphuZhrAbNjrzeGvhfLVKuqcXuib4A6vU6SNJjQVaJmNzZrdRlV2FlAONUDlpog+bWQQU5
	6oM9T+O3kXinjndyHPiR1w9gdj0avSA6nGLiyuE7aGw6gVbGcmWKUaQVOdWk5udy81sLsxt6Z94
	S4fV3OzOoQS6QDvvqOL1AExmMJmO5A3YgmwMDxEjR6iB2Yf8n+YzK+var+nvAFLhEaIFYycKnK6
	8HyJXwCpDlbEyBdrSZu4DLmqbh1/5qtEOBBPFjYX8Pi2y3dkYXbj4hnGWS0huiYAvj2+cOLK4nI
	obHWHTqEs9Xe1qchcIGBPc3mieaP16uz2n8Gb0FXcxyw8CfJEEJUrp6giGxpXkjuknTt/0ISmzI
	ReyI+JFaZ/+fD5PQC95mU5VlKI/g7vY45uM/BoLdOxPXN1CLu7iGDJaVkKucBRXLZVDUz7pWpo1
	hJUsMxQJ0y4H+Zefovo6ZK3220fRCLh6sauELjFUFnPA==
X-Received: by 2002:a17:903:4686:b0:2f1:b8a0:2237 with SMTP id d9443c01a7336-2f1f4d67f79mr1482255ad.35.1796522762912;
        Sat, 05 Dec 2026 18:06:02 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:4af:b01b:ed89:6bed] ([2a00:79e0:2eb4:9:4af:b01b:ed89:6bed])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm10382564a91.9.2026.12.05.18.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:06:02 -0800 (PST)
Date: Sat, 5 Dec 2026 18:06:01 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
In-Reply-To: <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
Message-ID: <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
References: <20261129212551.1812084-1-rientjes@google.com> <20261129212551.1812084-3-rientjes@google.com> <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:

> > Signed-off-by: Christoph Lameter <cl@gentwo.org>
> > Signed-off-by: David Rientjes <rientjes@google.com>
> 
> In this case the co-developed-by should include Mathieu as well? And then
> also S-o-b to be according to the rules?
> 

Good question.  Will include the co-developed-by.

Mathieu, can I add your Signed-off-by?

> ...
> 
> > +
> > +MODULE_LICENSE("GPL");
> > +MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
> > +MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");
> 
> ^ because this
> 
> > +MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
> > +MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
> 
> 
