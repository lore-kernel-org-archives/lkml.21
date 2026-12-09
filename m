Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850656;
	b=SAInb3Y/8dnFPwZybKuA746ibx010ECG2j+jynjK58S/8WclswrqL1IYd1NEwwoaWaSh
	 KjafKOkUJ3zJVotlcVE6GYCtM00cIK8FHv6UiQXvd6DdQVjysm+toxUbSYNMGf7HjgHDv
	 B378Am8go8N9u5fyfMb36HYjUkdY+6sB3xsHIfQugY6rtF24n9rwIsuRQJaKFeufieFpx
	 ijQC74Z9S8l2T5UZGB2ftUUMT7KiCf/xOnyJs4oKlaVVCTpxJcAe3Fhyp20kIxXQxVqbv
	 CuTXSrQGrP5kde2e5O904Ro9uACI+EyHvF1eWd3tOJIWN7CcbjgiYWd7f4BVupNSi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1CiWmCrWrNMoqUtnnl+TrHiRVRESXlmhjGvI1bwq5pg=;
	b=MDVAAMWBG8L1M7esmj/JTQNNkJCHuVF8qdscHlj1y/iNM4nJ6FbZ8NyuBNzdL2NcJFlg
	 C+2kb3fvULshYFo7U518RdPGHImNbzCarBJrRrfvOZkkiwfvKBSF/0L+xijB+8gexVbow
	 G5qxHXQK5k6tT1WfHfBOenEOW3f+tKOK+Z5FqVY07hcJvv63B/u01x1RfyhXO/akrXZTR
	 QrNNcGJKD1Vw8vDF/qsIL9oOSDdvyjvD2dW/aRxrjWP7hnZmSI4q1mt4q+ucsFLePuhRU
	 +mbCeBpIsAzTnmqdxb16jLKBky7SJISE8YXCHxM7OqtvZB86bK1hjTtsd2aVQjhQ5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ltqb3U3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EA6606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ltqb3U3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B003F1F00A04;
	Wed,  9 Dec 2026 21:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850655;
	bh=1CiWmCrWrNMoqUtnnl+TrHiRVRESXlmhjGvI1bwq5pg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ltqb3U3TRL+rnVzWh7MFdXCbb8uIeAABuGh0RcL8HFFwycOAlCtRFCD4Nd+1P73RK
	 QM3Ju2BXxbm0WK3wY6BEknH+afV6hhrnEjauQk++xARnOBktNkTIKQd0RRX/SQkzhY
	 bH8bY3/QJ2lPft8pb4gdlk890gvMmInK2a70PhaMByKnZ3EUP5uSaKydzzsm1q9KaP
	 g+sBUsRMxn/BJlZkujMCUVTdQgKYTl27h5/hd26/vwfrcSWs3BGBkdygeiLgdV+o0b
	 SFhpfeTD7rMsHNe3SDWkr+0PhSA3zeke/fVhsONBOScm9HhDwne+id+KhixxfHCKpJ
	 vd4WnQdiena8A==
Date: Wed, 9 Dec 2026 15:10:53 -0600
From: Rob Herring <robh@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 15/19] accel: ethosu: Validate resize operations
Message-ID: <20261209211053.GA677964-robh@kernel.org>
References: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
 <20261120-ethosu-fixes-v5-15-52d459acdb84@kernel.org>
 <CAPsqS2TKu+m+0tzJmA-z_3oLsVMJeGZzy_=-fNLzW3YJrGe_xg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPsqS2TKu+m+0tzJmA-z_3oLsVMJeGZzy_=-fNLzW3YJrGe_xg@mail.gmail.com>

On Sat, Nov 28, 2026 at 01:32:10PM +0100, Tomeu Vizoso wrote:
> Hi Rob,
> 
> On Fri, Nov 20, 2026 at 3:58 PM Rob Herring (Arm) <robh@kernel.org> wrote:
> >
> > Resize input coordinates are controlled by the scale, offset, and step
> > registers. Require those values to be explicitly programmed and validate
> > their scale and step relationships before calculating feature-map bounds.
> >
> > KERNEL_WIDTH_M1 and KERNEL_HEIGHT_M1 specify the input dimensions for
> > resize, not a convolution footprint to add to each sampling coordinate.
> > Compute the final sampling position using the signed resize offset,
> > check it against the input dimensions, and include the upper sample
> > only for interpolation modes that use it.
> >
> > Pass zero-based maximum coordinates to feature-map validation, as for
> > other operations. Keep the block-step relationship based on the stored
> > M1 block dimensions, as required by the hardware.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> > ---
> > v5:
> >  - Use signed resize offsets and the programmed input dimensions.
> >  - Account for interpolation mode when including an upper sample.
> >  - Avoid adding input dimensions to the sampling footprint or converting
> >    the maximum coordinate to an element count.
> >  - Do not validate an accumulator input for resize as the accumulator is
> >    never used for resize.
> >
> > v3:
> >  - Fix width and height calculations to account for kernel size reported
> >    by sashiko
> >
> > v2:
> >  - new patch
> > ---
> >  drivers/accel/ethosu/ethosu_device.h |   8 ++
> >  drivers/accel/ethosu/ethosu_gem.c    | 161 ++++++++++++++++++++++++++++++++++-
> >  2 files changed, 168 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
> > index 368daac25acc..6aa7f035f32c 100644
> > --- a/drivers/accel/ethosu/ethosu_device.h
> > +++ b/drivers/accel/ethosu/ethosu_device.h
> ...
> > +
> > +static int calc_sizes_resize(struct drm_device *ddev,
> > +                            struct ethosu_validated_cmdstream_info *info,
> > +                            struct cmd_state *st, u16 mode)
> > +{
> > +       struct ethosu_device *edev = to_ethosu_device(ddev);
> > +       u32 ifm_width, ifm_height;
> > +       u64 len;
> > +       int ret;
> > +
> > +       if (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_WIDTH_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_KERNEL_HEIGHT_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_WIDTH_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_HEIGHT_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X_SCALE_N_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y_SCALE_N_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X_OFFSET) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y_OFFSET) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y))
> > +               return -EINVAL;
> > +
> > +       ret = resize_axis_size(st, 0, st->ofm.width, st->ofm_blk_width,
> > +                              st->ifm.width, mode, &ifm_width);
> > +       if (ret)
> > +               return ret;
> > +       ret = resize_axis_size(st, 1, st->ofm.height[2], st->ofm_blk_height,
> > +                              st->ifm.height[2], mode, &ifm_height);
> > +       if (ret)
> > +               return ret;
> > +
> > +       ret = feat_matrix_size(edev, info, st, &st->ifm, FEAT_MATRIX_IFM,
> > +                              ifm_width, ifm_height, st->ifm.depth, false, &len);
> 
> If I'm not mistaken, st->ifm.depth contains IFM_DEPTH_M1, but the
> pseudocode in the U85 TRM at 3.10.11 shows the hardware using the
> depth in OFM_DEPTH_M1 instead. Can you please check?
> 
> The same problem seems to happen for depthwise (3.10.3) and for
> pooling other than
> reduce_sum (3.10.10).

Yes. In fact, we should only require IFM_DEPTH_M1 set for conv and 
pooling reduce_sum.

Given it worked, that also probably means mesa is needlessly setting it 
in some cases...

Rob
