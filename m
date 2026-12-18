Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593936;
	b=M7bbgj0EHregZLZWeo6NXS3KaBXDqQDN6CCx4O1YvNt96S+PZWnBkrXkG+CqalePfuhg
	 ZuFRVSfoKL67vO7R8lNHjOpw6/3FC+xyjS57lVGVedOsE3AGDdI1QIuVsI1gkMYKVcpR8
	 sRF9kU/iCqBa+6hpGY1Re5qRcAe7/sc3bhOUNnfGpUMiHwg6huEjfPIrLCYteJUrjLl+n
	 U/5T9/GJkzKIW2x5RKGjnuZYSSU3RImwU2CZXwXC1kiDl9JmYaJMP0XyvHf9rh0O1z7VZ
	 S6DvsxP5KZMgWm37INJ4MF7bnvDgRG5e5u9hl6Ukldgp05c/FJpUxua7STy8UnFd+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593936;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mxBnMjBuubzQ9g6ARZgHP3YSpZ2hM3nGHIz8chtVE70=;
	b=15j67aRdps5OFPMyamXJXcugQqhAoCrJN3WArVgUVp4wVtm8ACL/uD1I1gN0yycRTBhK
	 YqesqmFI/pT1dYMgn5cjXJgr8rvhAlq5npGASlL/zxygff/Gab9ErCTVOclu1OGTtbHxk
	 XbdaopAnmHR9R94FHAd3pQ5B43vJsP23WJ61/u+uNfJVmbP6biGh8HFarjzfzMaYyhegx
	 UcN5GOAstz5eYMqbtCBHQ6OxKZifZxHKBTH5Emq2GYe0ETPW3uOwyBDGPGFDM1c4vAZA8
	 fe/dN7sfMRwflyS+KwLO6ff/VNcrHO4LdCl8y/FhoVDCnzfxKSiUE6R/viws4d9N6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki+I7fhr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E237E606A32E;
	Fri, 18 Dec 2026 11:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki+I7fhr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5E11F000D9;
	Fri, 18 Dec 2026 11:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593935;
	bh=mxBnMjBuubzQ9g6ARZgHP3YSpZ2hM3nGHIz8chtVE70=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ki+I7fhrMlQi7XLNIJWH0OR6EL2hm6dRkwaAJJ3icHC8HwP7hWlE3HdYVrKbap3RR
	 EsC4gNuj8oEEQQ/Xoa3Q7R9HTqS+Gvt2cAEEJo/2kva/2RIsW4JMrclSMcrhkSPglU
	 1EOeKVNoXuG8i2Yv2ZMgQ7anOGeVuwWArv9KpmXU+HGdO4m9LSKyo101w2ABCbT6Iy
	 jsiLix4a3FaVn1+R/GrNHuvBBSvGsTRTH6cswm+eXb7Saf0KTZal5oTF3NL7nIoBok
	 NjTuUCePGo/oR143/W3GmNHMyxMcGtj6xTEvvm8V6wVoFziCvbnBUsE1OhYrFUIEEN
	 cIW01V/YvVONg==
Subject: Re: [PATCH net-next v14 08/15] net: ethernet: oa_tc6: Drop frames if
 footer has FD bit set
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Fri, 18 Dec 2026 11:38:54 +0000
Message-ID: <179759393409.3147.11746380940386364201@kernel.org>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-8-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-8-75475944266b@onsemi.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: oa_tc6: oa_tc6_prcs_rx_chunk_payload() mishandles 1-byte
  FD frames

--

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> @@ -1194,6 +1195,28 @@ static int oa_tc6_prcs_rx_chunk_payload(struct oa_tc6 *tc6, u8 *data,
>  	if (tc6->wait_until_start_valid)
>  		return 0;
>  
> +	/* Drop the frame, if footer sets FD bit. Checking FD bit
> +	 * becomes important, when cut-through operation is enabled.
> +	 */
> +	if (end_valid && frame_drop) {
> +		/* Any buffered frame precedes this complete frame. */
> +		if (start_valid && start_byte_offset < end_byte_offset) {
> +			tc6->netdev->stats.rx_errors++;
> +			oa_tc6_cleanup_ongoing_rx_skb(tc6);
> +			return 0;
> +		}
> +
> +		/* Recovery may have already discarded the buffered frame. */
> +		if (tc6->rx_skb) {
> +			tc6->netdev->stats.rx_errors++;
> +			oa_tc6_free_rx_skb(tc6);
> +		}
> +
> +		/* The chunk carries only the end of the dropped frame. */
> +		if (!start_valid)
> +			return 0;
> +	}
> +
>  	/* Process the chunk with complete rx frame */
>  	if (start_valid && end_valid && start_byte_offset < end_byte_offset) {
>  		size = end_byte_offset + 1 - start_byte_offset;

[Severity: Medium]
Both offsets in the footer are inclusive, so a frame that fits in a
single chunk satisfies start_byte_offset <= end_byte_offset. A one byte
frame, for example a runt that the MAC-PHY aborts in cut-through mode
with SWO=0 and EBO=0, has the two offsets equal and does not match
this check.

When that happens, the dropped frame itself is not counted in
rx_errors. If a stale partial frame is sitting in tc6->rx_skb, it is
freed with oa_tc6_free_rx_skb() and counted as rx_errors, rather than
going through oa_tc6_cleanup_ongoing_rx_skb().

The worse part comes next. Since start_valid is set, we leave the FD
block without returning, and none of the later start/end checks match
either. We end up in oa_tc6_prcs_ongoing_rx_frame() with tc6->rx_skb
equal to NULL.

oa_tc6_update_rx_skb() then calls oa_tc6_look_for_new_frame() and
returns -EAGAIN. oa_tc6_process_spi_data_rx_buf() sets retry and calls
oa_tc6_look_for_new_frame() again after the chunk loop. That throws
away any frame started in a later chunk of the same SPI transfer and
leaves wait_until_start_valid set going into the next one.

Should this be start_byte_offset <= end_byte_offset? The existing
complete frame check further down uses the same strict comparison, so
it may need the same change. Or is there something in the spec that
rules out SWO * 4 == EBO with SV, EV and FD all set?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-s2500-mac-phy-support-v14-0-75475944266b%40onsemi.com
