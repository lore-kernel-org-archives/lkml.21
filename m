Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447125;
	b=z09eDLrHodknHw6m8mfTvRGpoHfbpBjV0JMMxgQcI+dHYGlVA/GOfZG3/g55+SX2eQUO
	 IJPcQKhGcaJnRX3EapEOjLEjpdu0bfLHm+xVh9eOmcpIiCsLtcR2xbxrsajkGosQCYQs2
	 7UtZ71s5GR1Wg8xVxltHvOcy/guIwVw+9cdiCOflxuZZUfB3TICa5i7yM7yj584QuI1jd
	 ndKzJ6oPcT1SwFE1SUA2QL5kixh9uHK4Sj1UIV/bBiy0c4wL7mUxdFQfOj78jGzkIvV3b
	 mvduzf5C9P2o7GxyVXETFfjxaR2JnA1VWJSLRv4+LDId6NoENv27gaqRnTaHlWtUNKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
	b=HZxfn0DqIWyG+P1TQ/0J3wpV+2xqIoMLA5aVkEZ8g1mBm0DRaPshSKnbS6DuiTc8OsFf
	 koXSVB3ndE8t05/SVJfWoc0GZdCdwMdFpXJ4J+fSiqjEMtF/VPC7umo1Fatk28xSGIPlk
	 7drBV33PSarGQMiYiS5AVYiigvbhQz4BarfW8Ap3DEzGZsXzy/cR67XVelWMivaZU9S14
	 n/j9N34XxUVR9Kd6lT+1H1NlNcDxal+nzX82WPeBh/qLzOZMhm1kP0VQzI8A5MaOyQ3cA
	 0KgW9sDUSEdFvEZr2ZnDFeNCaVJRsSORePGDKyT/HMC3nQyy/0lK7z/MfLgydUGvvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CE0606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CE0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1202609a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447124; x=1798051924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=PKZlCxBj7fik6SBBKvduO7WbUmmOnNFZHriw1BQOURC5SBq7D/RUAvz2xtw+ZuZi8X
         f48eOjSVew1rxUtF4J4I+e3Y4QxeF3HdexNV5Byo4S4hpnZ1YlRVNSlLr4sUIbDdei7F
         3iQQW+poO4zLIh+He4Cz30jJRUo4B/UzJn/KTb0RUaG5fgLVn3q68K4shkZtJo3Wl/ks
         rTQUNB0KEKhAdn3oS55hGdWWRvdRuVr0ZhWDMvSttCnNd7b8jJPNGMlDoidiRkRvl5fh
         T9MqNveDJ5mNQld/EUrh5bCy20YsJ22oMIqgawEC9/AyhqsN1/LA5dNyeZHUYOlqzeWQ
         3S2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447124; x=1798051924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=kp0WkQ6NsTpFKiwbPqW3hn8Zd9+Ys4lFHMXb6Bb24oyDnfsUZansmxpYUVgnAWJUIl
         5D9TAg4hd2HVTXUmKHm9LW596bXbQbQiDg9DBgfevdQ/EqC73yNA4z3zWEeMfbnpRNX4
         TwIESE0BXIEKdRm0TrG4ya/OzkIQ7SmsA268RHeYQGnKM4v0y6O9f/BzSRd3pa2xehTM
         vaHs4+/5aQLHpEuy1Pi70NFq3XpT2AmbdP92BWAuSoo1R2x0dDcYkhHJkAwzhc07dhoj
         0wmpAviOBXckjNt9DcExQ4f4L3Yp+5yu7qh2ZBvApiU0ubHgS5iLVfskqjVSP/4HtudS
         67dw==
X-Forwarded-Encrypted: i=1; AL+hErGwQJ4ERw2aPC4RJSndgwsTWOHSQ1xGaDMYxY/rr9gJzGfRiKG6QMXyTsiNPsY4kVYrjWbjRgDptURJTuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXLE8Xs8yMupr0wtBpaAcYc9//2SsEvnzUWKqtcLMGen63HKKh
	sYPbe74v7CQL8qCm9RYysZ0nKkEGC1YBdpmXT1/h5SuAlWQKeUWZ7yEF
X-Gm-Gg: AZFdTZehKCqh4MdiTbqhuS+XER6CvFltZUZH6xkrrhEbqyL8DePjI+CaZuBWLwQQwm3
	ovfDisgpTOtbOf626uhb2B8HX7GHt2OcTTxdRSPn4KNEd+yzHos1hsOefLVgx8i/DMiSOEX+Ixd
	pXcZ2greXYI3NUqhGX38vYoFOB12FamGPEmEvsaJs+MYwHrO0UEtVisIpgZGKeUJXbsFiVMxPOW
	IHyuTksjJBrnk5vKpJqVgvp723QEPcxk8VwtnodEUaUMSK/WM73nsDmn2nXMvMa08JddYvk+O0W
	4jq6orUgBkcJ0M0dohL9sXgqvKc/TUI5cgExqSfJXoN4+tonbPWeVrv6Bdqa9DYgbfLOZKmZC7q
	wTdKX/9Q7Ney3JdAY+6iip7MA35cA0jDQkq+h6A90zIyJeKgjfyIVxY7d5BWj/k8jIggHlHyZy7
	4ImcurBS9Nl8E96Y+U/XGp9ibpM5j7BC96nCEFEW4R25gmuZI2jH1OejgSF+cDHBHNCD7aTZlmw
	7L9UFXUnqvDgcM9+UtBhsDwlGmxfJLEvp4at0GSHj2rjXMu1HAAsU4vyM5lbRLobXJ1/16/PNKW
	VIzJAyROH62ptnMEPnYF//WpPZGr/rBFkCB+lU2p6gccuhz8tI4wud1adJtdcuRtnIFMWvAZSGY
	qclHNNC6LN47S1G6tZ1DxfkzO
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b94c9e5f54mr2935592a91.59.1797447123677;
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm3651637a12.23.2026.12.16.10.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
Date: Thu, 17 Dec 2026 02:51:55 +0800
Message-ID: <20261216185157.339088-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: 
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

On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > From: Han Gao <gaohan@iscas.ac.cn>
> > 
> > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > a dual-socket SG2042 board from Sophgo.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
> > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > @@ -50,6 +50,12 @@ properties:
> >                - sophgo,sg2042-evb-v1
> >                - sophgo,sg2042-evb-v2
> >            - const: sophgo,sg2042
> > +      - description: Boards with two SG2042 sockets
> > +        items:
> > +          - enum:
> > +              - sophgo,sg2042-pisces
> 
> > +          - const: sophgo,sg2042-dual
> 
> Does this actually serve a purpose? What will ever consume it?

opensbi needs to consume this node.
In dual sockets, the time is not synchronized, so opensbi must handle mtime.

> 
> > +          - const: sophgo,sg2042
> >        - items:
> >            - enum:
> >                - sophgo,srd3-10
> > 
> > -- 
> > 2.47.3
> > 
> > 
> 

Sent using hkml (https://github.com/sjp38/hackermail)
