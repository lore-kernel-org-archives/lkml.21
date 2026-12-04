Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418575;
	b=Fb4fVhK+SvRuG0wY155eDF5UanrZNKFaCooam5P9PxBK67MGF991vgs048VvtZ/yMaKv
	 O1XlHgKT17HUl5KHWR9CWWsCItfcQl7YaOfOTBsxjzxsPAG7IH8iLB6+wLMqPUcDJxRkZ
	 fKrofEIaGv1LnJXAxxLLTQ6F2rTCcmFjf0p/P/wK4WSQVXL7e4qNy65vsTmU780rybQXf
	 6+7QE1Msgk7tbmzWtErp+xKAx2Jdj0mkc5PsfP6LE9GXK3hMLITIDWyX+YWgSfxDqRGCv
	 6oluF9x6KaRvL//2iHFMYTwE5S0J6m+oz0/zto00a2+Y9F0+5/g59y++Vwm/iE/bX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418575;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=K/SOvWw7vvmx9sMGOYtQBiU2fIzA1El9vB1zh831JvY=;
	b=GXSgO2qqIyxACtGSUz+FUY4fvaBMZUL7SHxW8c2u2o34+p4WZXygHasa7VKvNcj16eQa
	 P9vDmKfOSk46icr1XBjUBbyVor8Gs4I+cBKaDp0U8duqK4iOscdXzpvvsC170Raj0RXMl
	 gvFN/EP5YRg83TpSEGsCTvJ/tSObEKD+wUF7O5M/oogDhBbY3L8ou6SjnaoMlmKUiaUh7
	 WTQ3KE5ESy/5n01SRhVTeE0FtFA0WXH5bzS9lCamXHsprQBa/MBdvZfx7h5YxqKjV1Qty
	 aZugyMhNwmU9gfAot8Mj/i9i4ekLip9hdqtFz63jUbBNc3il4nTdkTb858hiLi2PfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07232606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07232606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-8459f7bc7c0so611536a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:09:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418574; x=1797023374;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/SOvWw7vvmx9sMGOYtQBiU2fIzA1El9vB1zh831JvY=;
        b=ExC4HNviczIehLALvqa5BcpoVVNLZtXdCyuXGpkXPo6JsYiglIkdOgGeBIVY04zmlA
         c2yei4Z7v09v5PAuSCsGX6/Fi0g3IW2XPme15jECWPfeWvPng/FmtR1Q+i3vEJUH2aDj
         may1Ylv9+1ZojtwbnGCtd3P7kPDAk40KZrUDN5DwXBjShB5s+MGp3Qaj5YASJ2c9SN9D
         0ZI8zszdz2MNbv4zjRwF8JVq287hlgiLEgWTGLEVHURVPvPCqmVs41hnFAt1kWCgIAuB
         +5WGlCzCXm+TQmohBCd5PkDF78MFdSJr8D7DWKPa1zoPmLKpHyAjgfForOT+b7VsX04G
         fZ9g==
X-Forwarded-Encrypted: i=1; AL+hErH7pK3qGsEnCa8sSRTEWGWVxCcJkw+cfmTsJMRLxtmDc5zyZ5tFJa+0uaArQ/si+Pt/DZiJvJHGKn6Npmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pwPkQuj4PgTdIqwcVqtiZvxx3VgFC1/gAAKTikUEvqMJh4bll
	xZHgXGxbgRF2Mljv+708TML3aUNHgaf6f9JEn0s0W12M/NUiArYgd5ij
X-Gm-Gg: AZFdTZch/AXSGj2nJuKrF7M9kabmYhLr3xzkHbb7WSF9C4eMWBam1fktrExtzsLmec4
	YWxAc0p9SNzr3MkLGsv8Sd886keHya/as5OqAhmGIoBPUetVX62xWgyFxG/cWS/zx7BQuujAV5f
	0LLtnSkYHjrELafjjehff0IJfXe6QisaX7kFfJ4Nbjwl4IphfSZo/uz50OkMmM2LwTi3e0yGxcF
	qsRnlUNyDJprwdesA+iKH9XBypFsVWSwLGxRe6AxvSUz111i8LFONZhbBnpSS9oUBD1o5ovTUbj
	zWTPBkJMatGGFwxWUYM3jhHqB5Z+x5qaq347jp2HLY4DcNbZXhBNJyokwr7v0GmjQhsOuHkkFYL
	AOunlJYxuHxGE0lXjS4N5ssCfyoz2xkvW1L+WWKP57QRf2i+m/RUknN+UB4HNGLSMz4aaHd/kw9
	kFrMvz4YqLWWYk+Q5bI3F4y8tAC5tuS29aBwepPZ4lGli9YA0zQ+ujMWutyc1BFH6nvkhz6ULTm
	6smHXN2yFmL9/4/OmI8HKgGdk0dtSOsBy+5mabDvVvRMSGxdkmYj0JcWb4Gf7TTIQvZMc5Mi6PH
	vBPb8XPzcf7xtwUwinLvVvUG
X-Received: by 2002:a05:6820:1c87:b0:71a:ff0f:27d3 with SMTP id 006d021491bc7-71bf20938a5mr2701730eaf.68.1796418573958;
        Fri, 04 Dec 2026 13:09:33 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:b777:13a9:cdaf:56a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm2940475a34.21.2026.12.04.13.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:09:33 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Vaibhav Gupta <vaibhavgupta40@gmail.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Fri,  4 Dec 2026 15:09:29 -0600
Message-ID: <20261204210929.1556916-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axMPQyzeo9g6LTfE@gmail.com>
References: <axMPQyzeo9g6LTfE@gmail.com>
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

On Fri, Dec 04, 2026 at 08:06:43PM +0100, Vaibhav Gupta wrote:
> One good starting
> point would be to test my patches on a VM via QEMU device. If you would
> like to, you can do that testing.

Thanks for the offer, Vaibhav. My setup can only emulate the PIIX
controller, and I'm afraid I won't have time to take on the testing
either, so I'll have to pass on this one.

Weidong
