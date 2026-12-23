Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055152;
	b=kY6cefGKfEncIgAQsXr5U+Tk6O/wZe3NCBxOYXieqUUnFWns9cL7bP9r+DiRfpd0YAIu
	 s2Af5/pcIJoN2sDR9lZB7r9lfosdyKK2xkPqkn3T48a/iqz1v8gm0ADsZaHMh+vFU4vRg
	 6rDEAyPXBONTPthdAjq3VjNzKyI4z7+wyAbxlqaETgm9qf1ybRBwSaAK14NVxR4n2S4mE
	 BEXha5lcB7EU5y42EfaEexWEuvGguSe8P7mavrUmxNgBXrtSsfZyo3yprSBu+X/WZUsoc
	 oocOFrG+7Aeq/lwI4MBEuemLU9/vAPhOMs85ClIBpa4B4FveUlOxOUdMW9644pXfLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055152;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HaSJuiCGei8ou8Big4vr80HVu1jT4Swx/7t0E6i/0kQ=;
	b=5U2rH/C+6kabNWq3G3PuDPzydO8IzkSkdr3NX3HD0aN2JGMRBZqtHuqchwvqm/NZLJSL
	 +bCUILeQWwfy1wO755q3MA3foJhSnu1NW3mn7gtIUFcnpP5s2HXGdkfnaKIjROVVKPPa1
	 F/VMUxd6oAUjHVDmReUt3XFZ8G243QsQI+my1HzG4p04Rs+kcvMcMkytORl8fBu1qX+8O
	 WxaF6bdCTXjzqmG9auMCH/OuTxMsVoijXC3jU7T9L86wB1HRd9MwdJi02GrUyz4jGE4MM
	 Al0QzEyI2gMNYAIENPo11P6nqREB7eKflCXfIupaZjjFgIW+fpTh5ICj+frYWRh02tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua2aaSlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE349606A31A;
	Wed, 23 Dec 2026 19:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua2aaSlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8B21F000D9;
	Wed, 23 Dec 2026 19:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055151;
	bh=HaSJuiCGei8ou8Big4vr80HVu1jT4Swx/7t0E6i/0kQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ua2aaSlxQOOloNRjXQAK66ezdgXiyhA6vqHvQZijr8cgdrujfXLpBXNGpqiO9wKMl
	 qibnqutsE9NkBx5zDH2mGvmyr8Sm8LEuwwuF+NmQHBr9xqsnkupzv2Go18jqw9v6/s
	 AAdhbiuHsKDqmNGWqEPp/K2nLUg7SXlGGQUN5MQQcITcdR2+8gZsG0xEg7eMQW7Lmy
	 TX+adI6Gsw8CijtpodmFh8K1/ZsWU7ABntfdTFQqj2N2DjR6ijqLr8ZKJV6OW0BFu9
	 QFNicVthcla9bpE6zq1ycfTpyf5YkwMalX/5SI9aEcOwq32tMkVrg4WRYfSbcOOcn6
	 A4Vr0EaCPu92g==
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
From: netdev-bot+sashiko@kernel.org
To: brianvv@google.com
Cc: brianvv.kernel@gmail.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com, linux-kernel@vger.kernel.org,
 decot@google.com, boolli@google.com, emil.s.tantilov@intel.com
Date: Wed, 23 Dec 2026 19:45:50 +0000
Message-ID: <179805515025.179043.13007841585041018763@kernel.org>
In-Reply-To: <20261221194522.946791-1-brianvv@google.com>
References: <20261221194522.946791-1-brianvv@google.com>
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

- [Medium] The patch fixes one Tx completion consumer but leaves another
  with the same hazard.

--

idpf: add read memory barrier when checking Tx completion descriptor

This commit adds a dma_rmb() to idpf_tx_clean_complq(), placed right after
the GEN bit check on the Tx completion descriptor. On weakly-ordered
architectures, this stops qid, compl_type and q_head_compl_tag from being
read before the GEN bit.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> index aaa3ed3b744b5..5d43c68e866b8 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
>  		if (idpf_queue_has(GEN_CHK, complq) != gen)
>  			break;
>  
> +		/* Ensure no other fields are read until GEN bit is checked */
> +		dma_rmb();
> +
>  		/* Find necessary info of TX queue to clean buffers */
>  		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
>  					   IDPF_TXD_COMPLQ_QID_M);

[Severity: Medium]
Does the XDP/XSK send queue completion path need the same fix?

idpf_xdpsq_poll() in drivers/net/ethernet/intel/idpf/xdp.c reads the same
struct idpf_splitq_4b_tx_compl_desc through idpf_xdp_parse_cqe(). There is
no barrier on that path:

drivers/net/ethernet/intel/idpf/xdp.c:idpf_xdp_parse_cqe() {
#ifdef __LIBETH_WORD_ACCESS
	val = *(const u32 *)desc;
#else
	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
	      le16_to_cpu(desc->qid_comptype_gen);
#endif
	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
		return -ENODATA;
	...
	return upper_16_bits(val);
}

On little-endian builds, include/net/libeth/xdp.h defines
__LIBETH_WORD_ACCESS. A single u32 load then gets GEN and q_head from the
same snapshot.

On big-endian builds, the #else branch does two separate 16-bit loads.
Nothing fixes their order: C does not specify which operand of | is
evaluated first, and there is no dma_rmb().

Suppose the device writes the descriptor between the two loads. Could the
GEN check pass on the new qid_comptype_gen while q_head still holds the
value from the previous ring lap?

idpf_xdpsq_poll() turns that q_head into done_frames:

	ret = idpf_xdp_parse_cqe(&cq->comp_4b[ntc], gen);
	if (ret >= 0) {
		done_frames = ret > tx_ntc ? ret - tx_ntc :
					     ret + tx_cnt - tx_ntc;

idpf_xdpsq_complete() then calls libeth_xdp_complete_tx() on that many
tx_buf entries. idpf_xsksq_complete() reports them through
xsk_tx_completed().

If the stale head is too high, XDP buffers the device may still be reading
get freed or reported complete. If it is too low, buffers that were already
sent are never reclaimed. cq->next_to_clean also moves past the descriptor,
so the correct head is never read again.

The IDPF Kconfig entry has no endianness restriction. This branch can
therefore be built on weakly-ordered big-endian targets such as BE
powerpc64 or BE arm64.

In the non-word-access branch, would it work to read qid_comptype_gen
first, check GEN, call dma_rmb(), and only then read q_head?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221194522.946791-1-brianvv%40google.com
