Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177295;
	b=CJhhmYxZZ2YdFOGtiL6wiN/gPqUec3R7QqZ+OPCRoBp0Xze5k0JuEALPUcNnxs+kexie
	 gyOYTLp9+Tv0Z9iSwK9LIrWsBSE29vir+UyDYqBYGTuK6uZ7Q0mK+Fi0cjR5MTlBPI2E+
	 8guvTkqDLKG715Rl6NOSNoA7RCmp9hS9aF3SAFchyrnY+kbpftrAQTg0BeOaGLUOZixZ8
	 rf+ikcOOQcshCkOA/T4CJ2XrhnLa6rZU48/7iKOQIxP4jqea9ERlJtbRIuagUm2iUtVt2
	 TNszQ7Rj3VUBoHumho01kKm/ho4nkgOR7487oFxnozxQ2pWOqLIhy7Pg8YfwMz8er3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177295;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GxYSzyK48towOqtE14son+mPP9NRkBuoxItQongaU5c=;
	b=oLfKygODfwvkuhxNKupg6Sitocle7PhnKYiOP1NB7NjXDeuGWmkkKXZoskwyCR6oSZ4y
	 MFQlWV+HdxEnCYqwbIhj7tqgQDiHAtFly+6Gc2bFnBjFRutrn3J9sIk5A0ANTls1l8Q5I
	 xxPRMjswqRVcXPM3wIh19dHbQIC7ovZHy5y0cTLz1XmIh/Ri4yDRTnbP01F5OGAH+/MXf
	 iOjXabZt2Dka224/Dc1jFC6857J3bKIQ1q5TMVpFSMnsHUphsahEmLlyfd42gzE+FQA8F
	 X8uIHNHJxApqLowDUEJBxgCW6Cco5WNBbldiRnT1u6/J1S9JP1iHW6qNOxri1y0X+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vcgnbuYn;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CCF606A31A;
	Wed,  2 Dec 2026 02:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vcgnbuYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=GxYSzyK48towOqtE14son+mPP9NRkBuoxItQongaU5c=; b=vcgnbuYnwhKG/PJOhhYOgYS5b0
	zRlotGIlt4LfklgljJpzjcIMTSvnEU9JHj3+9nMGYkpRZNNWUI88hDRp5o7ggBhJpC+nnVS3YPtWU
	uGTUno9pJrRpKlMH0bw0CyVXJ45yOZ9Wl7iThZu9J+yeS0lUaSryVYf1840XTdQSUrxc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYZlK-002jCE-I8; Wed, 02 Dec 2026 03:08:02 +0100
Date: Wed, 2 Dec 2026 03:08:02 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network
 datapath
Message-ID: <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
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
In-Reply-To: <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>

> +	ret = read_poll_timeout(readl, val,
> +				!(val & FE_HASH_STATUS_INIT_IN_PROGRESS),
> +				FE_HASH_INIT_POLL_US, FE_HASH_INIT_TIMEOUT_US,
> +				true, fe + FETOP_HASH_STATUS);
> +	if (ret) {
> +		dev_err(dev, "FE hash init timeout: 0x%08x\n", val);
> +		return ret;
> +	}
> +
> +	return 0;

This can be simplified to:

> +	if (ret)
> +		dev_err(dev, "FE hash init timeout: 0x%08x\n", val);
> +
> + 	return ret;
> +	}

> +static int fe_class_write(struct device *dev, void __iomem *fe,
> +			  unsigned int idx, unsigned int sdb_idx,
> +			  unsigned int lspid, unsigned int lspid_mask,
> +			  unsigned int rule_priority)
> +{
> +	u32 data[20];
> +	unsigned int i;

Reverse Christmas tree.

> +static int cs_ne_ni_init(struct cs_ne *ne)
> +{
> +	u32 val;
> +	int ret, i;

Ditto

> +/* Probe errors run before any RX address is published to hardware. */
> +static void cs_ne_rx_cleanup(void *data)
> +{
> +	struct cs_ne *ne = data;
> +	struct cs_ne_rx_buf *buf;
> +	unsigned long index;



> +static void cs_ne_tx_reap(struct cs_ne *ne);

No forward declarations. Put the functions in the correct order.

> +
> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct cs_ne_port *port = container_of(napi, struct cs_ne_port, napi);
> +	struct cs_ne *ne = port->ne;
> +	struct net_device *ndev = port->ndev;
> +	struct cs_ne_rx_buf *bufs[CS_NE_RX_MAX_BUFS];
> +	dma_addr_t dma[CS_NE_RX_MAX_BUFS];
> +	void __iomem *desc;
> +	struct sk_buff *skb;
> +	void *data;
> +	u32 wr, rd, next, w1, hdre_hi, hdre_lo, pkt_size;
> +	u32 off, total, dma_bytes, seg, nbufs, remaining;
> +	unsigned int i;
> +	int done = 0;
> +	bool valid, retry = false, defer = false;
> +	unsigned long flags;

More Reverse Christmas.

Also, given the number of local variables here, maybe this function
needs breaking up into helpers.

https://www.kernel.org/doc/html/latest/process/coding-style.html#functions

> +static netdev_tx_t cs_ne_xmit_sg(struct sk_buff *skb, struct net_device *ndev)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_txq *txq = &ne->txq;
> +	int nfrags = skb_shinfo(skb)->nr_frags;
> +	u16 first = txq->head;
> +	struct cs_ne_tx_buf *buf;
> +	dma_addr_t dma;
> +	u32 free, len;
> +	int i;

> +static int cs_ne_stop(struct net_device *ndev)

Probably should be a void function. If anything goes wrong, there is
not much you can do about it.

> +static int cs_ne_set_mac_address(struct net_device *ndev, void *addr)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne *ne = port->ne;
> +	struct sockaddr *sa = addr;
> +	int ret, i;
> +
> +	ret = eth_prepare_mac_addr_change(ndev, addr);
> +	if (ret)
> +		return ret;
> +	/* NI_MAC_ADDR0/1 are shared; only the last byte is per-port. */

Can you explain that a bit more.

"ip link set address" lets you set the address on an interface, and
each interface should be independent of other interfaces.

> +		if (!ret) {
> +			if (fixed && memcmp(base, ne->addresses[id], ETH_ALEN - 1)) {
> +				of_node_put(np);
> +				return dev_err_probe(ne->dev, -EINVAL,
> +						     "MACs must share their first five bytes\n");

Why? Is the hardware broken?

> +static int cs_ne_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct device_node *np;
> +	struct cs_ne *ne;
> +	int ret, i, nports = 0;

	Andrew
