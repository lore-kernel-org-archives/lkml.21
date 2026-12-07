Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609986;
	b=jPEqh8WjWsMe3MmSU8NcrYDJgqP5+ferQ5ecDRNZ+YSK6FWBKX+3Y1wml6qihk37oacF
	 J8dLIAgibyxPWWzRCmvvxs9bzAxj27uiSLnh0/g6w00bxOFoIR/sNJMqEf4xc6lTHUxah
	 qTbwfy3BDp7Hhri1A0GwMbx28xJSFus66ak/BdTgucwKV9HAW76bAPqfwG2WDJizuJ1TM
	 wJyEPNOjhEgvyyZpfhuKMwcyZeq9PdRBqha2wCXeCr/PQa+lQtW/c62TCaW2JmmxA+7Uy
	 IwiW5m9Is3PrLLHOKqilI6RhyRNDcgig7SsENtokIXEr2rYTom2Up9esyjw2xe4AwgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609986;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=rIYrNbfX6fy9by/vyfWuoMcTbeK6Nt4Bl+GRHXl8v/8=;
	b=oPjUO+WCY9MRV92wGC1mwIpemKRzzJffvYbdmFg9tqqg2hsbjUKp0k35EANOwHTmbvRm
	 WSWEh/evQJBDruaCxHivvA4FAQg5xqPL+WodnreFE+KDaiqmtlq+TBkAa2aRz0gHzk0Z0
	 y0lZIU/10XjvxdF1SXiTB8aahFylC3EV32Sp81CtaDvGn1OGb7fYJ8ELaAYRua02/MIKi
	 MFi8+XQibrb3ioOidjeILuVf9mJGOEtMNCdb8CSfDerkePpiM9ZSXn9v/9QJ+iCjN5b6Z
	 +yjquakr43Lk34vtZ6WBAQziDcVI6Zb12hDZMABO+MB34wPhoy9DjURM4r86341GDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBaZs09F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E8A606A31F;
	Mon,  7 Dec 2026 02:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBaZs09F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404A91F00936;
	Mon,  7 Dec 2026 02:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609986;
	bh=rIYrNbfX6fy9by/vyfWuoMcTbeK6Nt4Bl+GRHXl8v/8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dBaZs09FrMYB9KejjGB78CwMGa5ojIc5Klq4Vv67unGk1BgzNWkD1Qr6JhFsJNzSS
	 Qni5wOaVy0pNSFy+V16szzYkZ0opdTx2zSUaifG+3W/A3fL0i6NhJu/cEVCGavmeSy
	 enZYvLi8V3cftjuxH7ysRc4Ns9zm8xaffc2DAQI0VTbKfcEHFx+l66GZN6xPjd+VyM
	 qdWa0mx9AkFCdYKj96YVRjuzfHeeZJ6e+n3Tm6x6EHnLlPEoFMx8fIr9zRvms8SGev
	 +9LZ7B0J4VoVX5ApojOH7+hdulbj0yByYub412QegrPRpdQ77gFua8QiOHCJ5W426E
	 ljtLE8uXgaaRg==
Message-ID: <bc3931e87d14861907f3bf92a863d356cb8aeb7d.camel@kernel.org>
Subject: Re: [PATCH net v8] net/rds: check the loopback address directly
From: Allison Henderson <achender@kernel.org>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 06 Dec 2026 19:19:45 -0700
In-Reply-To: <20261204103955.790-1-chenaibing@cmss.chinamobile.com>
References: <20261204103955.790-1-chenaibing@cmss.chinamobile.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Aibing,

Thanks for sticking with this all the way through v8!  The code looks good
to me, and it builds and tests cleanly.  The sashiko review only found low
level text nits this time, but a few of them are worth fixing:

On Fri, 2026-12-04 at 18:39 +0800, Aibing Chen wrote:
> __rds_conn_create() decides whether a connection is loopback by calling
> rds_trans_get_preferred() with the destination address.  That runs from
> the rdma_cm handler path, where cma_ib_req_handler() already holds
> rdma_cm's handler_mutex, so the check either takes that mutex again
> through the IB transport's ->laddr_check()/rdma_destroy_id() or holds
> rds_trans_sem under it, which lockdep reports as circular or recursive
> locking once a connection is established.

The handler's mutex is never taken again.  rdma_destroy_id() locks the
probe id's own handler_mutex, a different instance of the same lock
class. So, the above message should be revised. Something like:

rdma_destroy_id() there locks the probe id's own handler_mutex, a
different instance of the lock class the handler already holds, and
rds_trans_sem ends up taken under handler_mutex.  Lockdep reports these
as recursive and circular locking, but neither is a real deadlock since
the probe id is private.

>=20
> All the decision needs is whether the destination is a local address, so
> check that directly instead of probing every transport: compare against
> the loopback network for IPv4-mapped addresses, inet_addr_type() for
> IPv4 and ipv6_chk_addr() for IPv6.
>=20
> This is the same answer rds_tcp_laddr_check() gives, without taking any
> transport lock in the rdma_cm handler context.
>=20
> Reported-by: syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dccdb5058c3df2d94811c
> Suggested-by: Allison Henderson <achender@kernel.org>
> Link: https://lore.kernel.org/all/6f68f3e15dcbe159ccb4503f27329de05c12504=
7.camel@kernel.org/
> Fixes: ec16227e1414 ("RDS/IB: Infiniband transport")
> Cc: stable@vger.kernel.org
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> ---
> Note for stable: this uses ipv6_chk_addr(), so stable trees where IPv6
> can be built as a module need "depends on IPV6 || !IPV6" on CONFIG_RDS.
> ---
>  net/rds/connection.c | 42 ++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 38 insertions(+), 4 deletions(-)
>=20
> diff --git a/net/rds/connection.c b/net/rds/connection.c
> index c752a8623..e4143907f 100644
> --- a/net/rds/connection.c
> +++ b/net/rds/connection.c
> @@ -35,6 +35,7 @@
>  #include <linux/slab.h>
>  #include <linux/export.h>
>  #include <net/ipv6.h>
> +#include <net/route.h>
>  #include <net/inet6_hashtables.h>
>  #include <net/addrconf.h>
> =20
> @@ -169,6 +170,42 @@ static void __rds_conn_path_init(struct rds_connecti=
on *conn,
>   * For now they are not garbage collected once they're created.  They
>   * are torn down as the module is removed, if ever.
>   */
> +/*
> + * Check whether addr is a local address without going through the
> + * transports: this runs from the rdma_cm handler path, where asking a
> + * transport's ->laddr_check() would take rdma_cm's handler_mutex again
> + * or call into RDS transports under rds_trans_sem.

Same nit here about the mutex verbiage that the commit message had. =C2=A0

Also, the new helpers ended up between __rds_conn_create() and its header
comment, so the two comments now run together.  Please move the helpers abo=
ve
the "There is only every one 'conn'" comment so that the original comment f=
or=20
__rds_conn_create stays with that function.

> + */
> +static bool rds_conn_addr_is_local(struct net *net,
> +				   const struct in6_addr *addr, int dev_if)
> +{
> +	bool ret =3D false;
> +
> +	if (ipv6_addr_v4mapped(addr)) {
> +		if (*(u8 *)&addr->s6_addr32[3] =3D=3D IN_LOOPBACKNET)

Optional, but since this is a new helper, ipv4_is_loopback(
addr->s6_addr32[3]) reads easier than the cast and keeps sparse happy.

> +			return true;
> +		return inet_addr_type(net, addr->s6_addr32[3]) =3D=3D RTN_LOCAL;
> +	}
> +
> +	if (ipv6_addr_loopback(addr))
> +		return true;
> +
> +#if IS_ENABLED(CONFIG_IPV6)
> +	if (ipv6_mod_enabled()) {
> +		struct net_device *dev =3D NULL;
> +
> +		rcu_read_lock();
> +		if (dev_if)
> +			dev =3D dev_get_by_index_rcu(net, dev_if);
> +		if (!dev_if || dev)
> +			ret =3D ipv6_chk_addr(net, addr, dev, 0);
> +		rcu_read_unlock();
> +	}
> +#endif
> +
> +	return ret;
> +}
> +
>  static struct rds_connection *__rds_conn_create(struct net *net,
>  						const struct in6_addr *laddr,
>  						const struct in6_addr *faddr,
> @@ -179,7 +216,6 @@ static struct rds_connection *__rds_conn_create(struc=
t net *net,
>  {
>  	struct rds_connection *conn, *parent =3D NULL;
>  	struct hlist_head *head =3D rds_conn_bucket(laddr, faddr);
> -	struct rds_transport *loop_trans;
>  	struct rds_conn_path *free_cp =3D NULL;
>  	unsigned long flags;
>  	int ret, i;
> @@ -249,9 +285,7 @@ static struct rds_connection *__rds_conn_create(struc=
t net *net,
>  	 * can bind to the destination address then we'd rather the messages
>  	 * flow through loopback rather than either transport.
>  	 */
This comment no longer matches the check.  Something like "If the
destination address is local then we'd rather the messages flow through
loopback rather than either transport." would fit.

> -	loop_trans =3D rds_trans_get_preferred(net, faddr, conn->c_dev_if);
> -	if (loop_trans) {
> -		rds_trans_put(loop_trans);
> +	if (rds_conn_addr_is_local(net, faddr, conn->c_dev_if)) {
>  		conn->c_loopback =3D 1;
>  		if (trans->t_prefer_loopback) {
>  			if (likely(is_outgoing)) {
>=20
>=20
With those changes, feel free to add:
Reviewed-by: Allison Henderson <achender@kernel.org>

Thanks for working through this!
Allison
