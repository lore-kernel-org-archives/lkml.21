Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319750;
	b=BjtNg/cYw70AMe2NW0vCj5USRGp3y0FPcyBwSs22NIXioxOX1oW1DOC2wTrWXiouHbm7
	 nrnRVMqxqUwg1uz6CO7vtn2VwXwKDKJJPyPqHNUXXfVcQoH3yWstcQbG7fNroSgEXmxEn
	 exd9yuY+ffC03qpjsjO97iINFXlXcZSpL4DM/PmlVpoIHGxk3XjMo0nssj9OlQH7ub2z0
	 4ZhI818zeAKL1sfLbeg6OANBSVG1YmSOrUVSCIVnFQNAupgh0dZrasiaE0GoxvVd90n4O
	 nk0Zk26kodsvtB4vu+MJ3zuJkR1Lq7eOF+VgcAynXtRDg9MsPPe9fiJVNcxCgRYchuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
	b=mUgZSaloJfZe5V8a1u//PN8BFMU76l8PgAkJDYEoGmfE3OJa+hEFlL2l2yz5U9Wd3wwm
	 qhtf2uF4tcybxOsSWCBj7mbsVYjBiPDWY6pfbnjD00FTwXiFxt4BMkWsCmdYt74PfPVPo
	 GSLZaVwWJxqlG126lEG44VEZTR4bS8opJv4jDNZOvLe9UYqloziWJ1BszmiwWR0LSJFZt
	 WrLJi9pL47a2mPUvHEkwwjpjFnTW72lz4yApuHRKndNSEL9Elw6UgV52WgbDRLQe5QAfi
	 ESMMnVI7HFp3sMasz2p0Y3SabyH3GOLb2ZfIAuB86znSFVup/5X1zvw/SYyz90CvCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgyY4eqg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F73606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F73606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgyY4eqg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso98553f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319748; x=1796924548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
        b=VgyY4eqgzXnohq0bxTXMXigHCjG5Q4QFgyCZySAqjWgaXn7IsyVeuC88WDNp79fFKY
         aEpTKhuMj8JZfT8CKIsPmQpPlF03hD7YCqQ/HoJWTkiY7QxtWh/zSuHnaE+K/LC3rx+2
         eI4jK5mLU9XnTUPch+3x4OHD1ibmGUeoLxzApbtKmpEGy6Du/Bq1OK2cMow32iITw4MS
         2UkP/4mbrFGOmcHu8m0Jid21DABY6RtECanRsKzAL1dsk+/V2g/oF9WzchotjaGPEHAv
         WwU9hq9vv4WgN4FDafYYVhHW6igaXzUaGbw70T66SfgMKY8jPbcemZLXqg0jT+a8Ty1x
         oXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319748; x=1796924548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
        b=pBcwrOpBKOBM/cnnUyVTPKzLFGylV/+f1QRgCFqhoFMSykmV6gTumuWhHRV4aM8kh4
         55ezNEoYG8BEBbtOgenk08mSZEvGTbUzCyFdUw+kgJrePVy7j3rHSyo1w34uNPSOob56
         9nirX0/TV4pZGfXD5k6hPu5Q/qEPJSUQAlmx3frLNjw8cyZE8aSM2NcKVapnd16lzbo4
         BLI+NX6/wiHAebsCqQ/4Dh7MLA+2SOoOBCn3cdsX9UpiSzE9yyx7LcUzcb0J9W+YdhTV
         0Wsk2FlyQtMedVokCY65BW7nLb2JoYT92jc4Di7+ZRz/0ZejRW5K4siqA/jguYgXNpGa
         Q9cg==
X-Forwarded-Encrypted: i=1; AL+hErHvcJJnkVah49VVmDurAmUNToFmfSFVKLBC5jsA91yFQ5HPW9gB9flzC1FlCJPhhXhnS4lDqK+QztJ6LfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gi60ytiNhvWl/rZaJJjYGgDXQupcF/mUSrVxsSlyd69xH7uLW
	KmWWgIlWgn2BG2NXvFnvaTEFwfqVEWSaB2n/1qGvcXq2xVAzf7hkTfP0
X-Gm-Gg: AZFdTZelCMHf5pc15pul6JbhZD25+YjUlMHz6JMoBWTcxs5WF0yYhb71QPFdPK63O1/
	XJWEf6BsxM0nx2Q0bie1LL4OujjV3nokybweAFoh9npPPHaTXN9RYAnIgw8gRO3VcjGmP1JMTEX
	XtHLmNZID1ffcvG0y5xKLyPXxp3Mn8QsPe/W1gcSL1vaSNG6tY/Lhf0d9dn9FcJ1qWcGRZBhBaV
	FXHDy80PTesDQU+78Eziwb2AzOojZJvCNd8xWFkq2Op8AZZYugA0eisKKvCkBYSkDFMY3Fj6PEw
	jafBdWMXirfXD7NiyypQLE5fYmofqtV3hIGb+O9RDYPN0Xika+TUatZ9qpSw0dy3EE64pwEsnWS
	CRKr6PdfQiTmqo0jIXJKSxzgSwlLKmCki4i8KHBLtPA23qecjWV/Lla3C/05ouLq34lotEgj99n
	AYvxtNT493eyGFKkIO4YUpG2VuMmZTr0Sa2Vv8PEXSZSonEgJauyzsUDe0vBrCpOpX8oxDCSey3
	g8abCbFml+RuZkafUDNmczFMMxt0Rm1NQmagxi8z93ysksX2dkONOT/3mCeBYIrN5xCUq84uS6o
	yh5EVyegI5HAqgm1x8fGk1TPfUf4Dn71sKDazEjtYT9TDr4H9y4+/ggG2xj8KzfvIg45jDWc
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr92268682f8f.40.1796319747611;
        Thu, 03 Dec 2026 09:42:27 -0800 (PST)
Received: from localhost-live.home.vlan10 (053da82f.dynamic.tele-ag.de. [5.61.168.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm443976f8f.32.2026.12.03.09.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:42:27 -0800 (PST)
From: Joshua Covington <joshuacov@gmail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joshua Covington <joshuacov@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <masneyb@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again after unregistering it
Date: Thu,  3 Dec 2026 17:42:18 +0000
Message-ID: <20261203174218.142726-1-joshuacov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179631580115.3767986.8710364303949635390.b4-reply@b4>
References: <20261124231751.83938-1-joshuacov@gmail.com> <20261124231751.83938-2-joshuacov@gmail.com> <179629359981.3767986.8254684000680163977.b4-review@b4> <20261203151954.139565-1-joshuacov@gmail.com> <179631580115.3767986.8710364303949635390.b4-reply@b4>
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

On Thu, Dec 03, 2026 at 05:36:41PM +0100, Jerome Brunet wrote:
> I'm not too the sure the WARN() condition is needed though.
> It is very late for such a consistency check and what it is checking should
> be guaranteed by the registration code, no ? Can't we just skip the check ?

Right. I took the check over from Brian's proposal, and it never
triggered in my testing, neither in the KUnit runs nor on the CM5.

__clk_register() sets both pointers and clears them again if the
registration fails, so for the clk returned by the registration the
check always passes. The only case it would catch is if
clk_unregister() is being called with some other clk of the same clock,
e.g. one from clk_hw_get_clk(), which clk_unregister() has never checked
for either.

Brian, unless you had a specific case in mind for it, I will drop it in
v4 and clear hw->core and hw->clk unconditionally.

Thanks,
Joshua
