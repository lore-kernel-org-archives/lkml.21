Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511968;
	b=4NHaNUsrSuT/FEFh1WFj6r2tdEChxWcoPVvztkfCBl3nQYm/1AqJIQCo62x2f/ya8iX3
	 39DTzkLfS08CwEZJcOoIBHD9m6fJklTGNB0hKW9DyjeOj0uixbW7grpV181jmjPZEYZf2
	 UjWlMbgpgPhCVEZBbFd5Jzpn8q/je5J9ErDAs1WXiZYaAz6/HASm+gTJfqIC8PT4dUwY3
	 UoikOgzij60+ukS41bow1vKH/KofA4F+dLV/FkznFqHtbnPnpS5p3e3eW8tw2g/5HU3uB
	 lV7bjI2l0dNYhDUFZRqONiHRKdCRklOULu/pE+euVUMOdVQJJzAr/XG4xDIwPLXtVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511968;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N9YyGyAVj0bupkx8GHdo3TNjfYqLWTPraan57/5Pa7g=;
	b=2fgGA/8euKU1lD5oqwEJOVcqNFsbRGu0+w7xNYobAizdIUhOj7NjhfljtnZjFYuqd1Ox
	 737vwmYMeUDk+rpgFHPgSBEYQzUUvkymvxLvm5Du1AvbOmDk/sWTe3N+e2WfTpl5/VsVo
	 yQ+o/12tG6KAv1CDtB69EsKQd6rTFNowywIZKCcA+O0e0NKUOkfnbDQPzYXJJB6rnbs2o
	 P5JfJKogZbK0Z5hknaDCkXnfMyrOigphJgYbegYQy1CBdHm41TcqB9ZOmnxzyAytl4ITU
	 g946VDWo8n51RHkFhpRA6K3YZt8vBnrT19WsV91MHX2LrAEXuasOR7THurc5KxxhKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7yPElqQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCAA606A31F;
	Sat,  5 Dec 2026 23:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7yPElqQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9D2A1F00936;
	Sat,  5 Dec 2026 23:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511967;
	bh=N9YyGyAVj0bupkx8GHdo3TNjfYqLWTPraan57/5Pa7g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E7yPElqQh24VWCSWQY0vXqCRV5J+/MJlzoYv7VL6mPtBEsn2zaZxEF5pJDuQwr4fI
	 GK4FVM47zRAz8VXZ/Zqi1JNdkL9VF6Xe9DZDn7/tuMEI6ORCRlQJuwaRMceJ8KVeB8
	 eIr1OX0z5guqXi8M/B8LDMJBv79jLFN4CgjAjxxWAEhFh0/dORhwyvgjYD4SmTl8Y8
	 x8DnvulzsSumiFSb0Z92+AdQ7myAig+1vCYOFwjVWi9T97u55/yewNaf1T3ee8UalO
	 PqLPGFiVVdUlhyRGBsa1ZirB9mm27xWRjNM/+NGi9uajytsX3PvHKXnVVET2O0fEh5
	 AgOLBPtzkrXCw==
Subject:
 Re: [PATCH net v2 1/5] ionic: fix devcmds racing the BAR unmap on PCI reset
From: netdev-bot+sashiko@kernel.org
To: nikhil.rao@amd.com
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, eric.joyner@amd.com, abhijit.gangurde@amd.com,
 allen.hubbe@amd.com
Date: Sat, 05 Dec 2026 23:06:06 +0000
Message-ID: <179651196647.3148.12451569579359333936@kernel.org>
In-Reply-To: <20261204-b4-pr60-v2-1-9e0b5408a68e@amd.com>
References: <20261204-b4-pr60-v2-1-9e0b5408a68e@amd.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] ionic: commit message omits ionic_vf_start() fix and misstates
  callers

--

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> --- a/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> @@ -811,8 +813,10 @@ void ionic_vf_start(struct ionic *ionic)
>  	if (!(ionic->ident.dev.capabilities & cpu_to_le64(IONIC_DEV_CAP_VF_CTRL)))
>  		return;
>  
> +	mutex_lock(&ionic->dev_cmd_lock);
>  	ionic_dev_cmd_go(&ionic->idev, &cmd);
>  	ionic_dev_cmd_wait(ionic, DEVCMD_TIMEOUT);
> +	mutex_unlock(&ionic->dev_cmd_lock);
>  }
>  
>  /* LIF commands */

[Severity: Low]
The ionic_vf_start() hunk does more than apply the new rule. Before
this patch, ionic_vf_start() issued IONIC_CMD_VF_CTRL through
ionic_dev_cmd_go() and ionic_dev_cmd_wait() without dev_cmd_lock.
That let it interleave with any other devcmd, whether or not a reset
was in progress. This is a separate fix, and the commit message does
not mention it. Could you call it out in the changelog? Is the
existing Fixes: list right for it, or does it need its own tag?

The changelog also says the identify and port setup devcmds "run only
from probe and recovery". That is not quite accurate:
ionic_port_identify() is also called from ionic_link_status_check()
on link-up.

If I read it right, that path is still safe. It takes dev_cmd_lock,
and ionic_dev_teardown() destroys ionic->wq before ionic_clear_pci()
runs. Please have the changelog give that reasoning instead of
claiming these devcmds never run outside probe and recovery.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204-b4-pr60-v2-0-9e0b5408a68e%40amd.com
