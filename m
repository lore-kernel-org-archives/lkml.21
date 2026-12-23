Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055339;
	b=KQFzQN6EiKkrjYwDQk9Xf/ohoaQaYD0GhsauA58XFZD7tDoobMoRnRGtlmcwxS9ufL9e
	 6HHX5PaTo3tOQCLvM0Sk72mNvFMJajLRgdTcp8Z56O2ojqF1E5WKqUHSjic2WJ6Rp/tK4
	 uaQvb+ta8Z0KmthiMYPH5Md3GMvsY/2y52FKOoF6Mc8syiV4BRV4QldFPqm5pkEf9XmZ1
	 HxjgYRte/Un97HRwtk8zW8/NkMxRFhpXlmP+lauK7As3mbTd7qZDIjT2DDyjJUPvjGaI3
	 NbLKZnc/hypzc5MibmJzPLfTuWBQ9m+BX6vq9i0ZmUCMPPPpwcgWznMj3X/WQZU3YFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055339;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/aMKPF2Yowgn/qqp3j381t5TKuYYiQbgLeGjBT5sB28=;
	b=x3PXk00J14f7kJtekk1KmoTRP8Onsb5c7Q4v4ILLcXsua4DVi+2G82s73el+4NLzwPQw
	 8eLKwd+QjPmdbas7CtnGPQv9beR+h0bjTCWjBSUF2ActUECLRCctFdJ4MUZDJbhUSXGy6
	 XXaQSzbL+3iMr+22UmEUHlLpt2U2QrbcaErO/RUK+VIbQ6M5bP7mQYI1Jb6PVHgoo6bnL
	 iwR+AZ04JhOB2TzNa278eLTaSpXOBwON+bYLSSB3aTWQK3OqC7QoAZaCNvrwX0LbIXyTo
	 Th2FjBOn6rbKjYPinI4GCFF5aDVWpPW3Zm5GwXB3hdP3jwDfcU2R36rAiiusrQlWMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HiZaHH/I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD69F606A31A;
	Wed, 23 Dec 2026 19:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiZaHH/I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A229E1F000D9;
	Wed, 23 Dec 2026 19:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055339;
	bh=/aMKPF2Yowgn/qqp3j381t5TKuYYiQbgLeGjBT5sB28=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HiZaHH/IYnzC7uX7hTIJku0B/gYxt+bjm5McTOnxDS4XVPcNRaEHroarAkGDIP571
	 R2VmRSOzfGndM1dqTU065ch83H1mLaCBmvZE0cVAaEdyAU5D1pnmJsnch/31adgZci
	 8ElsCe7Q6b40O6Rz2m0WkhAemc0eJConjE6H/U3KVu/iHBqLKLCQDMAeq3vGeC9I1X
	 e+kuvTepjE1wU7mpkgLlrh5baCi09qPz3HIRF2g/h6TWnSK+HF8pVYbc3RAIGCZRYG
	 N7bGI2vmZNWpy5+slD/DQWC/v1+YGJ06QxmqBtVXYNe/9JyKKEM6fegbKgyk5cW08i
	 4jBttzLbRRsGQ==
Subject: Re: [PATCH net v3] idpf: wait for the reset completed state in
 idpf_check_reset_complete()
From: netdev-bot+sashiko@kernel.org
To: brianvv@google.com
Cc: brianvv.kernel@gmail.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com, linux-kernel@vger.kernel.org,
 decot@google.com, boolli@google.com, emil.s.tantilov@intel.com,
 pmenzel@molgen.mpg.de, aleksandr.loktionov@intel.com, Samuel.salin@intel.com
Date: Wed, 23 Dec 2026 19:48:58 +0000
Message-ID: <179805533821.179043.4677816135691200883@kernel.org>
In-Reply-To: <20261221194622.948378-1-brianvv@google.com>
References: <20261221194622.948378-1-brianvv@google.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes idpf_check_reset_complete()
  (drivers/net/ethernet/intel/idpf/idpf_lib.c:1901-1903) accept only…

--

idpf: wait for the reset completed state in idpf_check_reset_complete()

This patch changes idpf_check_reset_complete() so that it treats only
PFR_STATE/VFR_STATE == 01b (reset completed) as success. Before, any
non-zero value counted, including 10b (function active). The goal is to
stop the driver from re-creating the mailbox while an FLR of an active PF
is still in progress on the E2100.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> index bf59d63bb7ec8..a07b2a771d58a 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1898,7 +1898,8 @@ static int idpf_check_reset_complete(struct idpf_adapter *adapter,
>  		 * register for us yet and 0xFFFFFFFF is not a valid value for
>  		 * the register, so treat that as invalid.
>  		 */
> -		if (reg_val != 0xFFFFFFFF && (reg_val & reset_reg->rstat_m))
> +		if (reg_val != 0xFFFFFFFF &&
> +		    (reg_val & reset_reg->rstat_m) == IDPF_RSTAT_COMPLETE)
>  			return 0;

[Severity: High]
Could this cause a regression for VFs on the IDPF_HR_DRV_LOAD path?

On the PF, the DRV_LOAD trigger writes PFSWR, so a reset is actually
started. On the VF, idpf_vf_trigger_reset() sends nothing for DRV_LOAD:

drivers/net/ethernet/intel/idpf/idpf_vf_dev.c:idpf_vf_trigger_reset() {
	/* Do not send VIRTCHNL2_OP_RESET_VF message on driver unload */
	if (trig_cause == IDPF_HR_FUNC_RESET &&
	    !test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
		idpf_send_vf_reset_msg(adapter);
}

idpf_remove() sets IDPF_REMOVE_IN_PROG before its "leave the device clean"
call, so on a VF that call sends nothing either:

drivers/net/ethernet/intel/idpf/idpf_main.c:idpf_remove() {
	set_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
	...
	/* Be a good citizen and leave the device clean on exit */
	adapter->dev_ops.reg_ops.trigger_reset(adapter, IDPF_HR_FUNC_RESET);
	...
}

The spec text quoted in the commit message says the control plane writes
10b once VERSION completes, and that 10b stays until a reset finishes. In
two cases a VF can then reach the DRV_LOAD poll with VFGEN_RSTAT at 10b
and no reset pending:

  - The VF driver is rebound or reloaded (unbind/bind, or rmmod/modprobe
    in a guest) after an earlier instance completed VERSION.

  - The init_failed retry in idpf_vc_core_init() runs after VERSION
    succeeded but GET_CAPS or a later step failed:

	adapter->state = __IDPF_VER_CHECK;
	libie_ctlq_xn_shutdown(adapter->xnm);
	set_bit(IDPF_HR_DRV_LOAD, adapter->flags);
	queue_delayed_work(adapter->vc_event_wq, &adapter->vc_event_task,

In both cases the call chain is:

vc_event_task -> idpf_init_hard_reset()
  -> reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD)   (no-op on VF)
  -> idpf_check_reset_complete()

With this change the poll would never see 01b. It would loop 2000 times
at 5-10 ms (10-20 seconds), print "Device reset timeout!" and return
-EBUSY. idpf_init_hard_reset() would then log:

	dev_err(dev, "The driver was unable to contact the device's firmware. Check that the FW is running. Driver state= 0x%x\n",
		adapter->state);
	goto unlock_mutex;

After that, IDPF_HR_DRV_LOAD stays set (it is tested with test_bit(), not
test_and_clear_bit()). Nothing requeues the task, and the netdev is never
reattached. Wouldn't that leave the VF unusable until the driver is
reloaded or the function is reset by something outside the driver? Before
this patch, 10b was accepted and the VF came up.

For comparison, iavf_check_reset_complete() accepts both
VIRTCHNL_VFR_VFACTIVE and VIRTCHNL_VFR_COMPLETED.

The commit message names VFGEN_RSTAT/VFR_STATE, but the analysis and
testing cover only the PF (8086:1452). It also says the new check:

  "does not depend on how the field got to its current value"

That holds only if a reset was always requested or detected beforehand,
which is not the case on the VF DRV_LOAD path. The kernel-doc for
idpf_check_reset_complete() ("-EBUSY if it's in reset") and the firmware
error message would also be inaccurate here.

Would it work to either send a VF reset on DRV_LOAD and on the retry
path, or to apply the strict 01b check only when a reset is actually in
flight?

>  
>  		usleep_range(5000, 10000);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221194622.948378-1-brianvv%40google.com
