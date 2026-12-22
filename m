Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934718;
	b=qVWMHCs0tlsVrdgHHL7Hq1qk1vnuZpjr+DqDJVqDugDI9EAnVgvtgFB3NO+LImfA4Ua+
	 27n5Fw/hac4DnDu8hsqiz+8GSaZQ5XrV5j3Or4wD+LGYQG2K12fBaG0SLlJJkFZMZHC4g
	 Dv6iPaOHHy7MLqa6pSjiPa65WL1YBtqCyOnnbqJ314QUIUQFMRuW0CfzXKSZPBD6Ms7zn
	 DyQEapf2WpfOXKY7VlaGrcwESVSsldRV3WU37L5anB2gODZfts6ZXC791Ko7C/pF/y//Z
	 qkZNUQGslGjKEvaalTCCRS6MEY2JBYGiAsPxYpQj2YF6ev0zCC9lyHH1OfyrLsIxwEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934718;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
	b=nTVveYq09eY5X9i01HN4XhThkALqF1SRywfsNWig0nW1/IJA+NeS5snmsj9ogE49cEJa
	 xzflmMwtGq0K6WqGocAF1YIptWjyXyL41yOEZKmlVgwJNRWSCqCcBWo8/wP9hx2R2TA3l
	 zGFr110BH5deu8r5pwBYjlnP+FaExZbo/cqE2Lszq562n4VAD/Jts8sU3DhirT4GxDQg7
	 EUlSfTUWvIEZtFRMousqyPRShCXWJT3NMeoHz2amZNtOcClSFpaZcew5/vrHpcJaGXcYt
	 jW3WCC2PC2Klsh+y3oqPl5RVVyk1O6QjXrSAh2k7aXWkXYzfw+ZKW8Um/UdkoX1lhBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7759606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7759606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso235758f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:18:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934716; x=1798539516;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
        b=ZF2miEdoUh4j40PG5UWnb2mXehCf//wz2aD/HFJr1/gR34kUQuvJOklo68L99auI53
         0wij7MNzUi6ETTdJ0s3x9PiideGeC9n3G8z3uMGCuXJEaYArrlCtz3qn12HAJIam/9al
         e8MHNTYkvzFB49Med+XkVRvLxISv3tIhLGmjrEumBHUO8S4Z/lajW6G+HRgjokqNMtxK
         Md+K+6SNjB3u/ymA4qL5mPdmC3JWr7IAjppa2g7j/xssUUPJSDsfWw4ccjXpHfTqyPeD
         fIrvREppgj78sln5X1zVTaukO69MXum4lCCVqT5BzjIQiL6qiOLnN979QHQ9vjUk0MAL
         ddwQ==
X-Forwarded-Encrypted: i=1; AL+hErFjIZH+fi4gTe55N4YgTWs52P+IUIOS4BYnClaqjvess41kGxLv6V2+lzNZ4UFo1Aep2LKoMKoXniGn1Tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEftBTk+4BucHN+8m99mJANCJpDPYZ3BlyST2ZSPtquvgVCIEzY
	Y2yhZnouUY+CtskVfqEyT0a4dNGQZ5Yn7UduVYSKP6KGR5P032L5SPH7
X-Gm-Gg: AZFdTZfzVsMdfRnDFRIjV6u88qscs/IKq0tV/dghiqChat/fTIAiCM8yOxl7dqyGm9L
	Et+to7Pu17S0vOTmzlCetVVPYEQwHkJEMGiXvjFe3b1QoiN7ZSeFibMSZf+tvzl6wcxUZcjsz/r
	OSCH6Ga1oFybMr5DRRQv/rhAIdj27Q21v4arVlOKonUzRth7ut7Ol4z1murLetKRiFJvdCKeLH8
	Nvlnq0k0r4YqyzerrRye4l1HtdD0JwNe5jfIbIEYgYR2RKK42uXraou/0ROPE6wOLU/OFUm+iKa
	nZLpNBR9PbhmK6HBRpF6XkVPCm/+MZV9MDQViky9poSmEc18MuryYUoEUy2jGAW78VmPd3p8dZQ
	IFypJpM+fRxYn6tbMBGjn1dmYmooVutdL7bY5QLVFiBS02tv+wDZOglOwYzaDVqxz0IZpx7bEym
	p45ScpLyIJG7cnWahBjYIdqDi8+MM1cuzOOgmRCfvwjTrWnRt+a5pUzSdmvxUpCbc04/CcpNarZ
	xrEvIYXjnLRau7Yr9Ouef13Os9SvQoBHcmjFdZ8r9HHcUu84ZeuXkTBbCq3rW+IyGYAk1DQnDoK
	N9swsRt/zwSG2ht35KA7IGOeAdU4HpUrupt7U5qUklSLf+t0KzjRQyo+0e//FxQEa45ru7LF/0i
	zcWb5wyiq6LMs3YBYzFFmhKLjZ9jBsSMeTbvbAbjWy0TxgQ==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr29308755e9.35.1797934715910;
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5663068f8f.33.2026.12.22.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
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
	Heiko Stuebner <heiko@sntech.de>,
	Hanjie Lin <hanjie.lin@amlogic.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the matching L0s exit latency
Date: Tue, 22 Dec 2026 10:18:33 +0000
Message-ID: <20261222101833.543058-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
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

On 22/12/26 05:04, Igor Velkov wrote:
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this series.

I tested v3 on a Khadas VIM4 (Amlogic T7), with the T7 PCIe support I
am preparing and a Samsung PM951 NVMe at 5 GT/s x1. The PM951 supports
only ASPM L1, so this does not cover the L0s case, but I see no
regression:

- PORT_AFR reads 0x1b2cff00 and GEN2_CTRL 0x000001ff. As on your SM1,
  the common clock N_FTS field (bits 23:16) stays at 44.
- The Root Port advertises an L0s exit latency of more than 4 us.
- Link up at Gen2 x1 with ASPM L1. 427 random reads with pauses, a
  1 GiB sequential read, 10 NVMe rebinds and 3 suspend cycles
  (pm_test=platform) give no error, and the AER counters stay at 0.
  Read speed is the same as before the series.

The T7 support needs its own match data, so I will rebase it on your
series and give the T7 entry the same N_FTS and latency values.

Tested-by: Lucas Tanure <tanure@linux.com> # T7 (VIM4), NVMe, ASPM L1 only

Thanks,
Lucas
