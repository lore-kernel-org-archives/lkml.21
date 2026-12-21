Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877270;
	b=vb8TrW7H9SltRoTzl3OA4ruAn7O18ol7U3jfb+QGlQGS+jmtW07qFF2P7/K0trBYZ8MX
	 ElpU0R3pLtm8Dsx6Bwm5d8rO1M8LN1d4prtQsfSNnxxGDQT0zDWpIhm3K/kXKIIdfXaaI
	 eopQLQetMpa9qRFiuwXhqRhE6dk76JDUSWeMKk4Nn7XKd+BQWhe2KFaVKQRSUJNbroPJ0
	 uvS2PycebI4mV/qvVRz+EZyE4v4CiRXR2MHGYtKSwpef+3iYDj/QRyS//E4g+6FS/Ifsn
	 A67JHINrRaBNfm16mJrHQO8tNYyxzj+aaf1kWFog+nwwTwqGKx2NjcOK3fEFYVf65BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=;
	b=IHhrrMgguuzET65rmlVtBtFfSyeemJvmwL+wtwmo9+zRAsvdaqIUzfVr5xnQtrhbFZ8P
	 MDlUWvYKP9XZzfvgUeKZhojQPasplyrsJr/IFaknMFcMXdqcZXNiargHONhxZLZceBNBA
	 iwh+qbNYl0EwhgDCjpawOtnHoRPuNlBWAqtVLtdOKePue2bOiRv4DWOJIJEw8pGL0iBcj
	 ib1MJth9XxIXng6OsEds3/4uyVzrnkQNKKIb3Qp/1qf2JnoTON6aFBM0M60m02IoovnEJ
	 WLBKmsxO5gHndl7R549sm++Vzo5RdCzHdA/7LtTKzssFLTstXrpvKSBYLqYjCNyqo/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EFF606A604
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EFF606A604
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso362775e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:21:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877268; x=1798482068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=;
        b=uGWIyxx7/fxfpgxBIpCsHxF5d/MoCON6l4uBX+MHjMWI8u0BCqpgR4+hY1gtij7DsT
         C0jf4kR6ikH9BYj+iz8AvbkT0WVNp4c9PrbVEFy0jcGEyH+T2qpoObGWFmbSM0Va8Oqj
         jxK0FjSY8LraV0s/Gg3cIAWulmaLFky4tB3hxNbWNhsMRyD2AJ+W5chztWkrmhKX/T17
         8hSbjMbOmEfiC4Sxbly7kGhYlGe3ne6+aUxd8mS4//stR6ZTOUvDhSo7tXTKs1thoVcr
         +EWC5x3xRrWDVs8VQv6tYMVkRyMTH6X63qUiSuz7U16arIIyUwjdjrzQiLDjUgLL0yqQ
         RiaA==
X-Forwarded-Encrypted: i=1; AL+hErErcBfyq4A34TuCbT0wsyPltihAnMwc6Gne/93tfx44blf2WmTBwBM3oU7jG3E8ODSu9odTJn4gTgDaJNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwfldjtkMZzmJjcKclQMlnajwR1lNkQa4e7/wLsQwWjMs0PKx0
	Nep/8uYb0ZcKJaeLRFbOsi4oZVfAS0ItqY3jK5lgWWp6dGybaVV2D8Ae
X-Gm-Gg: AZFdTZc9MPY0ndYL82IoDDPRYruw0n1Z22B5Q3gZAxJKUmd7z8iaAIPxul6mkk72Pvh
	ez4Ado85FMbFfpLJPEI7E5at25o2/DZY/LvLk5wCfEHyLxkVs8QPphFxHMjnaURRdid/QzaTVkK
	k3HNFnvVrTbyduErHXuVuE6ZwvS28DnW5TNJQhDIwryCQ4uozcJW4yGh1IJwHwaEt+U1BEMPs/O
	kzpONg2l44gq7CV78h654cMLSEgYntgNL1JKbAeleLduz7Qnq6pKGvXT+veiRIcfprF6kb4VnWv
	fMiH8LGWJOeePQ35yn+CyRdpMnYkq8HwOnM00S++RIN0nabKi7tUAqy7+SlF3zfaoNTNH9D3Hih
	SL110z4muOGKsCfvbvZ15464BdS5jmT8EuSbZDf44IU8TzFnui+5mqlWIELCUhuy8+UjfM+D1gu
	kpHsBaU+q8PMLL3ovDpsfFmPy3Cl7Q9Ko/iCf6AS/QGCDR7TitNiVg3CBUjsSyV99A0tnseyy//
	MrygsjNojDdbR4QFRDwtdCpg5sWekFcZ6ZuBiTh4NyNMw1kt0H7O0LADLciMp4TkMCj6RwM4aIL
	1o6ZwvW5NKZjobZ4UXUFscgVjAsSfuRRrTBdwi0ws8dGp6BwdOSjDjbr8XU0jKfdUsOX9VI382u
	b00lCVTTLzkjBNVK5m3pYRzDmJKFTtAbDLZvI/1KCOyEhjg==
X-Received: by 2002:a05:600c:314a:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdb258b276mr150919075e9.25.1797877268107;
        Mon, 21 Dec 2026 10:21:08 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm211400695e9.10.2026.12.21.10.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:21:07 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Date: Mon, 21 Dec 2026 18:21:05 +0000
Message-ID: <20261221182105.634263-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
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

Hi Igor,

On 19/12/26 01:17, Igor Velkov wrote:
> Lucas, patch 2 changed, so I have not carried your Tested-by.  Could you
> run v3 on the T7?

v3 works on the Khadas VIM4 (T7) with a Samsung NVMe in the M.2 slot. The
kernel was next-20261215 with pci-meson.c from next-20261218, your v3, and
my unmerged T7 support on top.

With pm_test=platform, 4 deep suspends and 1 s2idle all passed, one of
them during a 1.5 GiB read. genpd switched the T7 PCIE domain off each
time. After each resume the link was at Gen2 x1, the first 64 MiB of the
disk had the same SHA-1, and there were no AER errors. I did not test a
real firmware suspend or hibernation.

One T7 difference touches patch 1: on T7 the APB reset puts the PHY
register back to its default value. So my T7 patch will run
meson_pcie_reset() before the PHY power-on, for T7 only.

About the L2 timeout, you asked if the T7 glue or the NVMe is different.
Bit 12 does work on the T7, but when the link starts in L1 the bit is
cleared too early. I held it for different times before clearing it, with
the link in L1 (0x14) at the start:

  hold time       reached L2 (0x15)
  none, as in v3  0 of 5
  10 us           0 of 1
  100 us          0 of 1
  300 us          0 of 1
  500 us          0 of 1
  1 ms            2 of 5
  2 ms            4 of 4
  5 ms            3 of 3

In the runs that failed, the link was still in recovery (0xd or 0xf) when
the bit was cleared, and then it went back to L1. In one run the link
started in L0, and there the short pulse was enough. Reading the vendor ID
of the NVMe just before the short pulse did not help (1 try).

Could v4 keep the bit set until the LTSSM reads L2 idle, with a timeout?
These numbers are from one board and one drive, so I would not use a fixed
2 ms. I can test v4 here.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas
