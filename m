Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582538;
	b=2KY+Y3gTNwcXT6wLFXMoEu/r08fxQ+y786b+DvVYams5fihymk6EHeEks+tmfDNZtFbK
	 cdx/gwVGC7QJIZWbbKsurkYoWkEMBOLf+Z3XlwVGUjVIWAO95lwRn4i3+V759Vs2SVU63
	 MqGRSIbX5jAakITAJDQJ224e1KTSXiuYE+Z2g/T7kLaQ21hb8qoUbsaYUJkvk5Q+IdS1g
	 R0/tn6syTshpHUJFXGaNfsyoJ94XndrstPzqCqH+o5Xfz73UEORYE/87rmfPi35q9oXJu
	 SrfxAAC6ZS1LDT106NkSX1yxLULsgONsMEN/Nf/hBHJhF3xnBddR2qHca7Fj1U7rN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582538;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BrzZZkITI27NqvnpjjL5ORGuKOAM1Wu5b9Xv2s3WRfY=;
	b=l3eRhbJ4S2Bguhcb+ezVdm86JjdD7B8F8bjweCfb3TDAbFllbKsgAk9u6dzUY5UshH+0
	 BMtDpCUiu0zg8YytZICKa9mJe8IqyoCLyiT+388SC73nYRuFN7YKzHBzWWHpwRCyGWnlU
	 ZPnbk2v0uUoCzPf0/BWULCfhBJF11rr15Aa9ANM1Hn0WQ6gspUNiiOrZoqI022aUBFOBM
	 0CMsk3pZyW2vBuaG9XH5FTCyGy5HkhettWuwpUkm9jt5H/ZhRLg/+n8HXM2aa2wzdkN8s
	 RgJkLZS1QxJMX/v1mzAWsVWPDoGqcfKxyPYYFrBiNjma/OpqGIBDscdyNzUjRwYG0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZoLr5st;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C723E606A31F;
	Tue, 29 Dec 2026 22:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZoLr5st
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C311F000D9;
	Tue, 29 Dec 2026 22:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582538;
	bh=BrzZZkITI27NqvnpjjL5ORGuKOAM1Wu5b9Xv2s3WRfY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dZoLr5stsOpT+1qq0HbsRIRpSU2EZ5DU+JVZg7uonRkJHsaECJU6HR3SXTf+SpBwl
	 aU4Oih/LldlAaQGl+AS+pBYNjWvlgzN0pU+3vjcCx/cPe0710WWdjtgYbmw/68FMeH
	 fGtwy0ykCFvcIkqAsmLmuKyaq+svA/MpYNh4HEztFyStKzIbfHLW4gn6HPYn1jjSYT
	 yk1GkFXp6H6kUWXhnqZQbc4WmkhpFcVeoo8LGU1yA1DhS0y0nCLScxyYq80HbhEWOW
	 UiYRkL45AAKaIKsROj0rVDtFJjOnPNpVcxoOMbgw9JzyS05ZjDlIKjxcb4++AVLxrf
	 cveKV/bdJcZQw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, 
 saravanak@kernel.org, devicetree@vger.kernel.org, graf@amazon.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev
In-Reply-To: <azIoNZnFL0y9UY8b@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
 <azIoNZnFL0y9UY8b@kernel.org>
Date: Tue, 29 Dec 2026 17:15:36 -0500
Message-Id: <179858253622.942462.8368755536360971250.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1747; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=22r9E19bApsh13VbtJUIYQ1qzWKvJKWlNPwojneAz/g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNDEIJ7wCRCuaAeHudzxUfiXut58WDdUu+FKlZ
 4JQAX+jbP2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazQxCAAKCRC7dyhM23N6
 3l+DD/oDKzRf2JiH1iRQerzH2kxCN0zFKOQqt3L3fS6MJbrOtojx2PhdpWTcg9XmV2WAsLrmaLJ
 9iKir2U+HUE+IYfOSTRxOZQp6TGQKAaA7DkbN1wta2LKAxBP7cC5I3o/FtteX/x68k2QWHhEaC5
 p456uG5IDMTE3DztqRFlYioV/f4LZw+SmesymvJ1t2WfHCAvcICcbS2790ZFh8ZqcXpqZSkch2k
 dSUrx8WPIHAuqqca7AgPtmoLWGSDpU570NDr3vMNaTp8RyIYxtyttSyrJ8P8HLLmCxNJ2P7NbQr
 34Jf489CrlypiIkp/ZalqaXoMVc7xV7+0EBcZHh6tqiPViIz6o9FvrHKds/yDOQyLzLzOzD0hSk
 zhWQSitlKhvy+Vh2OyWUiqGBIduL5lWqaOJe2AM8CVlvdXsYck0gXxx1kur3jrFEit/6A+e7kJT
 SwK90IMwtKpu3xJy1vz+5/hibcpqyYI7zxjuX1Irl8/TdaDFkLIidYb10mQ1SFZskSXAMWpzmmt
 eq7hOPP0DIpcP0o38u9ljIDGZijabLIeHBHuVB/OY/HH6kEV7j7QEIpTp+jE7dGSrsbehm7AJu4
 4fFrHtKOD5CSr+IOH4nRQjZXXxmCSEB/AdEIeVBcuqCDQI7PJbt3ETZ6V9kjZz/j1xrf5T5/cD1
 R6iC9MMRLXBWSEA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-28 11:13:25+02:00, Mike Rapoport wrote:
> On Thu, Dec 24, 2026 at 05:29:38PM -0500, Pasha Tatashin wrote:
> 
> > A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> > properties in /chosen and can reuse the memory they describe. On the
> > next kexec it copies its boot FDT, but the code that removes those
> > properties is compiled out. A third kernel with kho enabled can then
> > try to revive state at addresses that no longer belong to the handover.
> > 
> > Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> > new properties only when the current kernel supplies a handover.
> > 
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  drivers/of/kexec.c | 4 +---
> >  1 file changed, 1 insertion(+), 3 deletions(-)
> > 
> > diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> > index bb4e0d9bfd38..2c5e1edc1ed1 100644
> > --- a/drivers/of/kexec.c
> > +++ b/drivers/of/kexec.c
> > @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
> >  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
> >  {
> >  	int ret = 0;
> > -#ifdef CONFIG_KEXEC_HANDOVER
> >  	phys_addr_t fdt_mem = 0;
> >  	phys_addr_t fdt_len = 0;
> >  	phys_addr_t bootmem_arr = 0;
> > @@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
> >  	if (ret && ret != -FDT_ERR_NOTFOUND)
> >  		return ret;
> >  
> > -	if (!image->kho.fdt || !image->kho.bootmem)
> > +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)
> 
> Can the new case go as a separate if? Would be a tad more readable.

Sure, I will send a v2.

-- 
Pasha

